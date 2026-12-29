data "aws_caller_identity" "current" {}

locals {
  state_logs_prefix = "terraform-state/"
}

# DEVOPS-17: Access logging is intentionally disabled on the
# destination bucket to prevent recursive log delivery.
#trivy:ignore:AVD-AWS-0089
resource "aws_s3_bucket" "tfstate_logs" {
  bucket        = var.logs_bucket_name
  force_destroy = false

  lifecycle {
    prevent_destroy = true
  }

  tags = {
    Name      = var.logs_bucket_name
    Component = "terraform-state-logs"
  }
}

resource "aws_s3_bucket_versioning" "tfstate_logs" {
  bucket = aws_s3_bucket.tfstate_logs.id

  versioning_configuration {
    status = "Enabled"
  }
}

# DEVOPS-17: SSE-S3 is required for the S3 server access
# logging destination bucket, according to AWS documentation.
#trivy:ignore:AVD-AWS-0132
resource "aws_s3_bucket_server_side_encryption_configuration" "tfstate_logs" {
  bucket = aws_s3_bucket.tfstate_logs.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_public_access_block" "tfstate_logs" {
  bucket = aws_s3_bucket.tfstate_logs.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_ownership_controls" "tfstate_logs" {
  bucket = aws_s3_bucket.tfstate_logs.id

  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "tfstate_logs" {
  bucket = aws_s3_bucket.tfstate_logs.id

  rule {
    id     = "ExpireAccessLogs"
    status = "Enabled"

    filter {}

    expiration {
      days = var.logs_retention_days
    }

    noncurrent_version_expiration {
      noncurrent_days = 1
    }
  }

  rule {
    id     = "RemoveExpiredDeleteMarkers"
    status = "Enabled"

    filter {}

    expiration {
      expired_object_delete_marker = true
    }
  }

  depends_on = [
    aws_s3_bucket_versioning.tfstate_logs
  ]
}

resource "aws_s3_bucket_policy" "tfstate_logs" {
  bucket = aws_s3_bucket.tfstate_logs.id

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Sid       = "DenyInsecureTransport"
        Effect    = "Deny"
        Principal = "*"
        Action    = "s3:*"

        Resource = [
          aws_s3_bucket.tfstate_logs.arn,
          "${aws_s3_bucket.tfstate_logs.arn}/*"
        ]

        Condition = {
          Bool = {
            "aws:SecureTransport"       = "false"
            "aws:PrincipalIsAWSService" = "false"
          }
        }
      },
      {
        Sid    = "AllowS3ServerAccessLogDelivery"
        Effect = "Allow"

        Principal = {
          Service = "logging.s3.amazonaws.com"
        }

        Action = "s3:PutObject"

        Resource = "${aws_s3_bucket.tfstate_logs.arn}/${local.state_logs_prefix}*"

        Condition = {
          ArnEquals = {
            "aws:SourceArn" = aws_s3_bucket.tfstate.arn
          }

          StringEquals = {
            "aws:SourceAccount" = data.aws_caller_identity.current.account_id
          }
        }
      }
    ]
  })

  depends_on = [
    aws_s3_bucket_public_access_block.tfstate_logs,
    aws_s3_bucket_ownership_controls.tfstate_logs
  ]
}

resource "aws_s3_bucket_logging" "tfstate" {
  bucket = aws_s3_bucket.tfstate.id

  target_bucket = aws_s3_bucket.tfstate_logs.id
  target_prefix = local.state_logs_prefix

  depends_on = [
    aws_s3_bucket_policy.tfstate_logs,
    aws_s3_bucket_server_side_encryption_configuration.tfstate_logs,
    aws_s3_bucket_lifecycle_configuration.tfstate_logs
  ]
}
