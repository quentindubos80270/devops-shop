provider "aws" {
  region = "eu-west-3"

  default_tags {
    tags = {
      Project     = "devops-shop"
      Environment = "shared"
      Component   = "terraform-state"
      ManagedBy   = "terraform"
      Owner       = "platform"
    }
  }
}