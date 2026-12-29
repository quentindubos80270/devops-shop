terraform {
  backend "s3" {
    bucket = "devops-shop-shared-s3-tfstate-dc9694ce0002"
    key    = "shared/terraform.tfstate"
    region = "eu-west-3"

    encrypt      = true
    kms_key_id   = "arn:aws:kms:eu-west-3:623609442007:key/25f228a7-fede-493c-8ceb-a9870308d638"
    use_lockfile = true

    allowed_account_ids = ["623609442007"]
  }
}