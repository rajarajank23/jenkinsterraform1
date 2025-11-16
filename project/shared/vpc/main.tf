terraform {
  backend "s3" {
    bucket       = "my-terraform-backend-20252025"
    key          = "shared/vpc/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
  }
}

provider "aws" {
  region = "us-east-1"
}

# Shared VPC Module
module "shared_vpc" {
  source              = "../../modules/vpc"
  vpc_name            = "shared-vpc"
  vpc_cidr            = "10.0.0.0/16"
  public_subnet_cidr  = "10.0.1.0/24"
  private_subnet_cidr = "10.0.2.0/24"
  az                  = "us-east-1a"
}

output "vpc_id" {
  value = module.shared_vpc.vpc_id
}

output "public_subnet_id" {
  value = module.shared_vpc.public_subnet_id
}

output "private_subnet_id" {
  value = module.shared_vpc.private_subnet_id
}

