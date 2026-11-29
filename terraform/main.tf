terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}

module "security_group" {
  source      = "./modules/security-group"
  sg_name     = "devops-terraform-sg"
  description = "Security group for Terraform demo"
  environment = "Dev"
  vpc_id      = aws_vpc.devops.id
}

output "security_group_id" {
  value = module.security_group.security_group_id
}

output "security_group_name" {
  value = module.security_group.security_group_name
}
