module "network" {
  source = "../../modules/network"

  name_prefix = "devops-shop-shared"
  vpc_cidr    = "10.20.0.0/16"

  subnets = {
    public-app-a = {
      cidr_block        = "10.20.1.0/24"
      availability_zone = "eu-west-3a"
      public            = true
    }

    public-app-b = {
      cidr_block        = "10.20.2.0/24"
      availability_zone = "eu-west-3b"
      public            = true
    }

    private-alb-a = {
      cidr_block        = "10.20.11.0/24"
      availability_zone = "eu-west-3a"
      public            = false
    }

    private-alb-b = {
      cidr_block        = "10.20.12.0/24"
      availability_zone = "eu-west-3b"
      public            = false
    }

    private-rds-a = {
      cidr_block        = "10.20.21.0/24"
      availability_zone = "eu-west-3a"
      public            = false
    }

    private-rds-b = {
      cidr_block        = "10.20.22.0/24"
      availability_zone = "eu-west-3b"
      public            = false
    }
  }
}

module "security" {
  source = "../../modules/security"

  name_prefix      = "devops-shop-shared"
  vpc_id           = module.network.vpc_id
  application_port = 80
}

module "ec2" {
  source = "../../modules/ec2"

  name_prefix           = "devops-shop-shared"
  instance_profile_name = "devops-shop-shared-role-ec2-k3s"
  security_group_id     = module.security.security_group_ids["k3s"]

  instances = {
    server = {
      subnet_id     = module.network.subnet_ids["public-app-a"]
      instance_type = "t3.small"
      volume_size   = 30
    }

    worker = {
      subnet_id     = module.network.subnet_ids["public-app-b"]
      instance_type = "t3.small"
      volume_size   = 30
    }
  }

  depends_on = [module.security]
}

module "rds" {
  source = "../../modules/rds"

  name_prefix = "devops-shop-shared"

  subnet_ids = [
    module.network.subnet_ids["private-rds-a"],
    module.network.subnet_ids["private-rds-b"]
  ]

  security_group_id = module.security.security_group_ids["rds"]

  instance_class    = "db.t4g.micro"
  allocated_storage = 20
}