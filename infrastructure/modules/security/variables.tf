variable "name_prefix" {
  description = "Prefix used for AWS resource naming"
  type        = string
}

variable "vpc_id" {
  description = "ID of the VPC"
  type        = string
}

variable "application_port" {
  description = "Application ingress port on the K3s nodes"
  type        = number
  default     = 80
}
