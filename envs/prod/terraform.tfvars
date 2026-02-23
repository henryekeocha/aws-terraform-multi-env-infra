project     = "cloud-infra-automation"
environment = "prod"
region      = "us-east-1"

azs = ["us-east-1a", "us-east-1b"]

vpc_cidr = "10.20.0.0/16"

public_subnet_cidrs  = ["10.20.1.0/24", "10.20.2.0/24"]
private_subnet_cidrs = ["10.20.11.0/24", "10.20.12.0/24"]

tags = {
  Owner      = "Henry"
  CostCenter = "Learning"
}
