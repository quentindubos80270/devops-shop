locals {
  ssm_logs_group_arn = "arn:aws:logs:eu-west-3:623609442007:log-group:/devops-shop/shared/ssm/session-manager"

  ssm_logs_terraform_roles = [
    "arn:aws:iam::623609442007:role/devops-shop-shared-role-terraform-plan",
    "arn:aws:iam::623609442007:role/devops-shop-shared-role-terraform-apply"
  ]

  ssm_logs_callers = [
    "arn:aws:iam::623609442007:role/devops-shop-shared-role-ec2-k3s",
    "arn:aws:iam::623609442007:user/quentin.dubos"
  ]
}

resource "aws_kms_key" "ssm_logs" {
  description                        = "Encryption key for DevOps Shop SSM session logs"
  customer_master_key_spec           = "SYMMETRIC_DEFAULT"
  key_usage                          = "ENCRYPT_DECRYPT"
  enable_key_rotation                = true
  deletion_window_in_days            = 30
  multi_region                       = false
  bypass_policy_lockout_safety_check = false

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Sid    = "AllowAccountKeyPolicyRecovery"
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::623609442007:root"
        }
        Action = [
          "kms:DescribeKey",
          "kms:GetKeyPolicy",
          "kms:PutKeyPolicy"
        ]
        Resource = "*"
      },
      {
        Sid    = "AllowTerraformKeyRead"
        Effect = "Allow"
        Principal = {
          AWS = local.ssm_logs_terraform_roles
        }
        Action = [
          "kms:DescribeKey",
          "kms:GetKeyPolicy",
          "kms:GetKeyRotationStatus",
          "kms:ListResourceTags"
        ]
        Resource = "*"
      },
      {
        Sid    = "AllowTerraformKeyManagement"
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::623609442007:role/devops-shop-shared-role-terraform-apply"
        }
        Action = [
          "kms:EnableKeyRotation",
          "kms:UpdateKeyDescription",
          "kms:CreateAlias"
        ]
        Resource = "*"
      },
      {
        Sid    = "AllowTerraformKeyPolicyManagement"
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::623609442007:role/devops-shop-shared-role-terraform-apply"
        }
        Action   = "kms:PutKeyPolicy"
        Resource = "*"
        Condition = {
          BoolIfExists = {
            "kms:BypassPolicyLockoutSafetyCheck" = "false"
          }
        }
      },
      {
        Sid    = "AllowCloudWatchLogsDescribeKey"
        Effect = "Allow"
        Principal = {
          Service = "logs.eu-west-3.amazonaws.com"
        }
        Action   = "kms:DescribeKey"
        Resource = "*"
      },
      {
        Sid    = "AllowCloudWatchLogsEncryption"
        Effect = "Allow"
        Principal = {
          Service = "logs.eu-west-3.amazonaws.com"
        }
        Action = [
          "kms:Encrypt",
          "kms:Decrypt",
          "kms:ReEncrypt*",
          "kms:GenerateDataKey*"
        ]
        Resource = "*"
        Condition = {
          ArnEquals = {
            "kms:EncryptionContext:aws:logs:arn" = local.ssm_logs_group_arn
          }
        }
      },
      {
        Sid    = "AllowSessionLogCallersDescribeKey"
        Effect = "Allow"
        Principal = {
          AWS = local.ssm_logs_callers
        }
        Action   = "kms:DescribeKey"
        Resource = "*"
        Condition = {
          StringEquals = {
            "kms:ViaService" = "logs.eu-west-3.amazonaws.com"
          }
        }
      },
      {
        Sid    = "AllowSessionLogCallersEncryption"
        Effect = "Allow"
        Principal = {
          AWS = local.ssm_logs_callers
        }
        Action = [
          "kms:Encrypt",
          "kms:Decrypt",
          "kms:ReEncrypt*",
          "kms:GenerateDataKey*"
        ]
        Resource = "*"
        Condition = {
          StringEquals = {
            "kms:ViaService" = "logs.eu-west-3.amazonaws.com"
          }
          ArnEquals = {
            "kms:EncryptionContext:aws:logs:arn" = local.ssm_logs_group_arn
          }
        }
      }
    ]
  })

  tags = {
    Name      = "devops-shop-shared-kms-ssm-logs"
    Component = "ssm"
  }

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_kms_alias" "ssm_logs" {
  name          = "alias/devops-shop-shared-ssm-logs"
  target_key_id = aws_kms_key.ssm_logs.key_id

  lifecycle {
    prevent_destroy = true
  }
}