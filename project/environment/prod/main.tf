terraform {
  backend "s3" {
    bucket       = "my-terraform-backend-20252025"
    key          = "prod/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
  }
}

# AWS Provider
provider "aws" {
  region = "us-east-1"
}

# Get shared VPC from remote state
data "terraform_remote_state" "shared_vpc" {
  backend = "s3"
  config = {
    bucket       = "my-terraform-backend-20252025"
    key          = "shared/vpc/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
  }
}

# SSH Key for Prod EC2
module "prod_ssh_key" {
  source   = "../../modules/ssh_key"
  key_name = "prod-key"
}

module "prod_sg" {
  source      = "../../modules/security_group"
  name        = "prod-sg"
  description = "Prod security group"
  vpc_id      = data.terraform_remote_state.shared_vpc.outputs.vpc_id
  env         = "prod"

  ingress_rules = [
    {
      from_port   = 22
      to_port     = 22
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    },
    {
      from_port   = 80
      to_port     = 80
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
  ]
}

# EC2 Module
module "ec2" {
  source        = "../../modules/ec2"
  ami_id        = "ami-0e1bed4f06a3b463d"
  instance_type = "t2.medium"
  instance_name = "prod-web-app"

  subnet_id             = data.terraform_remote_state.shared_vpc.outputs.public_subnet_id
  vpc_security_group_ids = [module.prod_sg.security_group_id]
  key_name               = module.prod_ssh_key.key_name
}
