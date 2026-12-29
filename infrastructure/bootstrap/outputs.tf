output "state_bucket_name" {
  description = "Name of the Terraform state bucket"
  value       = aws_s3_bucket.tfstate.id
}

output "state_bucket_arn" {
  description = "ARN of the Terraform state bucket"
  value       = aws_s3_bucket.tfstate.arn
}

output "state_bucket_region" {
  description = "AWS region of the Terraform state bucket"
  value       = aws_s3_bucket.tfstate.region
}

output "logs_bucket_name" {
  description = "Name of the Terraform state access logs bucket"
  value       = aws_s3_bucket.tfstate_logs.id
}

output "logs_bucket_arn" {
  description = "ARN of the Terraform state access logs bucket"
  value       = aws_s3_bucket.tfstate_logs.arn
}

output "logs_retention_days" {
  description = "Retention period for Terraform state access logs"
  value       = var.logs_retention_days
}

output "state_kms_key_arn" {
  description = "ARN of the KMS key used to encrypt Terraform state"
  value       = aws_kms_key.tfstate.arn
}

output "state_kms_key_alias" {
  description = "Alias of the KMS key used to encrypt Terraform state"
  value       = aws_kms_alias.tfstate.name
}