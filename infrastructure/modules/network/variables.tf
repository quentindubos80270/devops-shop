variable "name_prefix" {
  description = "Prefix used for AWS resource naming"
  type        = string
}

variable "vpc_cidr" {
  description = "IPv4 CIDR block of the VPC"
  type        = string
}

variable "subnets" {
  description = "Subnet configurations"

  type = map(object({
    cidr_block        = string
    availability_zone = string
    public            = bool
  }))
}