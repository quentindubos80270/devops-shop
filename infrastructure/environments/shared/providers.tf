provider "aws" {
  region = "eu-west-3"

  allowed_account_ids = ["623609442007"]

  default_tags {
    tags = {
      Project     = "devops-shop"
      Environment = "shared"
      ManagedBy   = "terraform"
      Owner       = "platform"
    }
  }
}