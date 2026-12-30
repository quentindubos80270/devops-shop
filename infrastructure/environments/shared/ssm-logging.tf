resource "aws_cloudwatch_log_group" "session_manager" {
  name                        = "/devops-shop/shared/ssm/session-manager"
  retention_in_days           = 30
  deletion_protection_enabled = true
  kms_key_id                  = aws_kms_key.ssm_logs.arn

  tags = {
    Name      = "devops-shop-shared-logs-session-manager"
    Component = "ssm"
  }

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_ssm_document" "session_manager_preferences" {
  name            = "SSM-SessionManagerRunShell"
  document_type   = "Session"
  document_format = "JSON"

  content = jsonencode({
    schemaVersion = "1.0"
    description   = "Document to hold regional settings for Session Manager"
    sessionType   = "Standard_Stream"

    inputs = {
      s3BucketName                = ""
      s3KeyPrefix                 = ""
      s3EncryptionEnabled         = true
      cloudWatchLogGroupName      = aws_cloudwatch_log_group.session_manager.name
      cloudWatchEncryptionEnabled = false
      cloudWatchStreamingEnabled  = true
      idleSessionTimeout          = "20"
      maxSessionDuration          = "60"
      kmsKeyId                    = ""
      runAsEnabled                = false
      runAsDefaultUser            = ""

      shellProfile = {
        windows = ""
        linux   = ""
      }
    }
  })

  tags = {
    Name      = "devops-shop-shared-ssm-session-preferences"
    Component = "ssm"
  }

  lifecycle {
    prevent_destroy = true
  }
}

import {
  to = aws_cloudwatch_log_group.session_manager
  id = "/devops-shop/shared/ssm/session-manager"
}

import {
  to = aws_ssm_document.session_manager_preferences
  id = "SSM-SessionManagerRunShell"
}