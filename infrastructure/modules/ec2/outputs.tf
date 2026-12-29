output "instances" {
  description = "K3s node identifiers and private addresses"
  value = {
    for name, instance in aws_instance.this :
    name => {
      id                = instance.id
      private_ip        = instance.private_ip
      availability_zone = instance.availability_zone
      ami               = instance.ami
    }
  }
}
