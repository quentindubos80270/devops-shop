output "vpc_id" {
  description = "ID of the shared VPC"
  value       = module.network.vpc_id
}

output "subnet_ids" {
  description = "IDs of the shared VPC subnets"
  value       = module.network.subnet_ids
}

output "security_group_ids" {
  description = "IDs of the shared security groups"
  value       = module.security.security_group_ids
}

output "k3s_instances" {
  description = "Information about the K3s nodes"
  value       = module.ec2.instances
}

output "ansible_transfer_bucket_name" {
  description = "S3 bucket used for Ansible file transfers over SSM"
  value       = aws_s3_bucket.ansible_transfer.id
}