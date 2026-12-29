output "vpc_id" {
  description = "ID of the shared VPC"
  value       = module.network.vpc_id
}

output "subnet_ids" {
  description = "IDs of the shared VPC subnets"
  value       = module.network.subnet_ids
}