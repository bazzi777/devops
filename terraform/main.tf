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

resource "aws_security_group" "terraform_sg" {
  name        = "devops-terraform-sg"
  description = "Security group for Terraform demo"

tags = {
  Name        = "devops-terraform-sg"
  Environment = "Dev"
}
}
