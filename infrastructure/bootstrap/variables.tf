variable "state_bucket_name" {
  description = "Name of the S3 bucket used to store Terraform state files"
  type        = string
  default     = "devops-shop-shared-s3-tfstate-dc9694ce0002"
}

variable "logs_bucket_name" {
  description = "Name of the S3 bucket used to store Terraform state access logs"
  type        = string
  default     = "devops-shop-shared-s3-tfstate-logs-dc9694ce0002"
}

variable "logs_retention_days" {
  description = "Retention period for Terraform state access logs"
  type        = number
  default     = 30
}