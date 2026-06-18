terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.50.0"
    }
  }

  backend "s3" {
    bucket         = "sourabh-2344312s-ssn"
    key            = "env/terraform.tfstate"
    region         = "us-west-1" #  Updated to match actual bucket location
    encrypt        = true
    dynamodb_table = "sourabh-2344312s-lock"
  } #adding new file to the repo
}

# The provider can still deploy your resources to Virginia (us-east-1)
provider "aws" {
  region = var.aws_region
}

variable "aws_region" {
  type        = string
  default     = "us-east-1"
  description = "AWS Region"
}

resource "aws_vpc" "main" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "demo-vpc"
  }
}
