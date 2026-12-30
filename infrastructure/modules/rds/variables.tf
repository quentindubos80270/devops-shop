variable "name_prefix" {
  description = "Naming prefix for RDS resources"
  type        = string
}

variable "subnet_ids" {
  description = "Private subnet IDs for the RDS DB subnet group"
  type        = list(string)

  validation {
    condition     = length(distinct(var.subnet_ids)) >= 2
    error_message = "At least two distinct private subnets are required."
  }
}

variable "security_group_id" {
  description = "Security group ID assigned to the RDS instance"
  type        = string
}

variable "instance_class" {
  description = "Amazon RDS instance class"
  type        = string
  default     = "db.t4g.micro"

  validation {
    condition = contains([
      "db.t4g.micro",
      "db.t4g.small",
      "db.t3.micro",
      "db.t3.small"
    ], var.instance_class)

    error_message = "The RDS instance class is not authorized for this project."
  }
}

variable "allocated_storage" {
  description = "Allocated RDS storage in GiB"
  type        = number
  default     = 20

  validation {
    condition = (
      var.allocated_storage >= 20 &&
      var.allocated_storage <= 40
    )

    error_message = "Allocated storage must be between 20 and 40 GiB."
  }
}