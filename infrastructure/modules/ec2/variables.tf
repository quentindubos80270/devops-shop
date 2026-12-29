variable "name_prefix" {
  description = "Prefix used for AWS resource naming"
  type        = string
}

variable "instance_profile_name" {
  description = "Existing EC2 IAM instance profile name"
  type        = string
}

variable "security_group_id" {
  description = "Security group associated with the K3s nodes"
  type        = string
}

variable "instances" {
  description = "K3s node configurations"
  type = map(object({
    subnet_id     = string
    instance_type = string
    volume_size   = number
  }))

  validation {
    condition = alltrue([
      for instance in values(var.instances) :
      contains(["t3.micro", "t3.small", "t3.medium"], instance.instance_type)
      && instance.volume_size >= 8
      && instance.volume_size <= 40
    ])
    error_message = "Instance types and volume sizes must comply with the IAM policy."
  }
}
