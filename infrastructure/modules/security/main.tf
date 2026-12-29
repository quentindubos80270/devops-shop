locals {
  groups = {
    alb = "Internal application load balancer"
    k3s = "K3s application nodes"
    rds = "Amazon RDS MySQL database"
  }

  internal_flows = {
    alb-to-k3s = {
      source      = "alb"
      destination = "k3s"
      protocol    = "tcp"
      port        = var.application_port
      description = "Application traffic from ALB to K3s"
    }

    k3s-api = {
      source      = "k3s"
      destination = "k3s"
      protocol    = "tcp"
      port        = 6443
      description = "Internal Kubernetes API"
    }

    k3s-kubelet = {
      source      = "k3s"
      destination = "k3s"
      protocol    = "tcp"
      port        = 10250
      description = "Internal Kubelet communication"
    }

    k3s-vxlan = {
      source      = "k3s"
      destination = "k3s"
      protocol    = "udp"
      port        = 8472
      description = "Internal Flannel VXLAN communication"
    }

    k3s-to-rds = {
      source      = "k3s"
      destination = "rds"
      protocol    = "tcp"
      port        = 3306
      description = "MySQL connections from K3s nodes"
    }
  }
}

resource "aws_security_group" "this" {
  for_each = local.groups

  name        = "${var.name_prefix}-sg-${each.key}"
  description = each.value
  vpc_id      = var.vpc_id

  tags = {
    Name      = "${var.name_prefix}-sg-${each.key}"
    Component = "security"
  }
}

resource "aws_vpc_security_group_ingress_rule" "internal" {
  for_each = local.internal_flows

  security_group_id            = aws_security_group.this[each.value.destination].id
  referenced_security_group_id = aws_security_group.this[each.value.source].id

  ip_protocol = each.value.protocol
  from_port   = each.value.port
  to_port     = each.value.port
  description = each.value.description

  tags = {
    Name      = "${var.name_prefix}-sgr-${each.key}-ingress"
    Component = "security"
  }
}

resource "aws_vpc_security_group_egress_rule" "internal" {
  for_each = local.internal_flows

  security_group_id            = aws_security_group.this[each.value.source].id
  referenced_security_group_id = aws_security_group.this[each.value.destination].id

  ip_protocol = each.value.protocol
  from_port   = each.value.port
  to_port     = each.value.port
  description = each.value.description

  tags = {
    Name      = "${var.name_prefix}-sgr-${each.key}-egress"
    Component = "security"
  }
}

# DEVOPS-20: Outbound HTTPS is required for AWS APIs, GitHub
# and external dependencies. No public inbound traffic is allowed.
#trivy:ignore:AVD-AWS-0104
resource "aws_vpc_security_group_egress_rule" "k3s_https" {
  security_group_id = aws_security_group.this["k3s"].id

  cidr_ipv4   = "0.0.0.0/0"
  ip_protocol = "tcp"
  from_port   = 443
  to_port     = 443
  description = "Outbound HTTPS for AWS and external services"

  tags = {
    Name      = "${var.name_prefix}-sgr-k3s-https-egress"
    Component = "security"
  }
}
