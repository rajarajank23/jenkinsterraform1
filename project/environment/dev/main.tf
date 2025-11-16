terraform {
  backend "s3" {
    bucket       = "my-terraform-backend-20252025"
    key          = "dev/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
  }
}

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

module "dev_ssh_key" {
  source   = "../../modules/ssh_key"
  key_name = "dev-key"
}

module "dev_sg" {
  source      = "../../modules/security_group"
  name        = "dev-sg"
  description = "Dev security group"
  vpc_id      = data.terraform_remote_state.shared_vpc.outputs.vpc_id
  env         = "dev"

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

module "ec2" {
  source        = "../../modules/ec2"
  ami_id        = "ami-0ecb62995f68bb549"
  instance_type = "t2.small"
  instance_name = "dev-web-app"

  subnet_id              = data.terraform_remote_state.shared_vpc.outputs.public_subnet_id
  vpc_security_group_ids = [module.dev_sg.security_group_id]
  key_name               = module.dev_ssh_key.key_name
}
