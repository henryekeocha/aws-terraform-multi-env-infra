terraform {
  backend "s3" {
    bucket         = "cloud-infra-automation-tfstate-us-east-1-5f3de62b"
    key            = "prod/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "cloud-infra-automation-tf-locks-us-east-1"
    encrypt        = true
  }
}
