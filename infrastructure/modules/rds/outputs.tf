output "identifier" {
  description = "RDS instance identifier"
  value       = aws_db_instance.this.identifier
}

output "address" {
  description = "RDS database hostname"
  value       = aws_db_instance.this.address
}

output "port" {
  description = "RDS database port"
  value       = aws_db_instance.this.port
}

output "engine_version" {
  description = "Actual deployed MySQL engine version"
  value       = aws_db_instance.this.engine_version_actual
}

output "master_user_secret_arn" {
  description = "ARN of the RDS managed master user secret"
  value       = one(aws_db_instance.this.master_user_secret[*].secret_arn)
  sensitive   = true
}