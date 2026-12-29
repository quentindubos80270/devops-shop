locals {
  tfstate_kms_name = "devops-shop-shared-kms-tfstate"

  account_principal = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:root"

  bootstrap_role_arn = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/devops-shop-shared-role-terraform-bootstrap"

  backend_role_arns = [
    "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/devops-shop-shared-role-terraform-plan",
    "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/devops-shop-shared-role-terraform-apply"
  ]
}

resource "aws_kms_key" "tfstate" {
  description              = "Customer managed KMS key for Terraform state encryption"
  customer_master_key_spec = "SYMMETRIC_DEFAULT"
  key_usage                = "ENCRYPT_DECRYPT"
  multi_region             = false
  enable_key_rotation      = true
  deletion_window_in_days  = 30

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Sid    = "AccountRecovery"
        Effect = "Allow"

        Principal = {
          AWS = local.account_principal
        }

        Action = [
          "kms:DescribeKey",
          "kms:GetKeyPolicy",
          "kms:PutKeyPolicy"
        ]

        Resource = "*"

        Condition = {
          ArnEquals = {
            "aws:PrincipalArn" = local.account_principal
          }
        }
      },
      {
        Sid    = "BootstrapKeyAdministration"
        Effect = "Allow"

        Principal = {
          AWS = local.bootstrap_role_arn
        }

        Action = [
          "kms:DescribeKey",
          "kms:GetKeyPolicy",
          "kms:PutKeyPolicy",
          "kms:GetKeyRotationStatus",
          "kms:EnableKeyRotation",
          "kms:ListResourceTags",
          "kms:TagResource",
          "kms:UntagResource",
          "kms:CreateAlias",
          "kms:UpdateKeyDescription"
        ]

        Resource = "*"
      },
      {
        Sid    = "DelegateTerraformStateKeyUsage"
        Effect = "Allow"

        Principal = {
          AWS = local.account_principal
        }

        Action = [
          "kms:Encrypt",
          "kms:Decrypt",
          "kms:GenerateDataKey"
        ]

        Resource = "*"

        Condition = {
          ArnEquals = {
            "aws:PrincipalArn" = local.backend_role_arns
          }

          StringEquals = {
            "kms:ViaService"                   = "s3.eu-west-3.amazonaws.com"
            "kms:EncryptionContext:aws:s3:arn" = "arn:aws:s3:::${var.state_bucket_name}"
          }
        }
      }
    ]
  })

  lifecycle {
    prevent_destroy = true
  }

  tags = {
    Name      = local.tfstate_kms_name
    Component = "terraform-state-kms"
  }
}

resource "aws_kms_alias" "tfstate" {
  name          = "alias/${local.tfstate_kms_name}"
  target_key_id = aws_kms_key.tfstate.key_id
}
