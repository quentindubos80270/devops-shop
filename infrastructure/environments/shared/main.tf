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