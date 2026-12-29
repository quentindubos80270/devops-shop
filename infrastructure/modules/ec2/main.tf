data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}

data "aws_default_tags" "current" {}

# DEVOPS-21: Public IPv4 is required for outbound connectivity
# without a NAT Gateway. Security groups block public inbound access.
#trivy:ignore:AVD-AWS-0009
resource "aws_instance" "this" {
  for_each = var.instances

  ami                         = data.aws_ami.ubuntu.id
  instance_type               = each.value.instance_type
  subnet_id                   = each.value.subnet_id
  vpc_security_group_ids      = [var.security_group_id]
  associate_public_ip_address = true
  iam_instance_profile        = var.instance_profile_name
  tenancy                     = "default"

  user_data = file("${path.module}/cloud-init.sh")

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
    instance_metadata_tags      = "disabled"
  }

  credit_specification {
    cpu_credits = "standard"
  }

  root_block_device {
    volume_type           = "gp3"
    volume_size           = each.value.volume_size
    encrypted             = true
    delete_on_termination = true
  }

  volume_tags = merge(data.aws_default_tags.current.tags, {
    Name      = "${var.name_prefix}-ebs-k3s-${each.key}-root"
    Component = "k3s"
  })

  tags = {
    Name      = "${var.name_prefix}-ec2-k3s-${each.key}"
    Component = "k3s"
  }

  lifecycle {
    ignore_changes = [ami]
  }
}
