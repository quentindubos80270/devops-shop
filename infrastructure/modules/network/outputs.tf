output "vpc_id" {
  description = "ID of the created VPC"
  value       = aws_vpc.this.id
}

output "subnet_ids" {
  description = "Map of subnet IDs"
  value = {
    for name, subnet in aws_subnet.this :
    name => subnet.id
  }
}