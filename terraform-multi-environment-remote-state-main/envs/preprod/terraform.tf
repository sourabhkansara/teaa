terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.50.0"
    }
  }

  backend "s3" {
    bucket         = "sourabh-2344312s-ssn"
    key            = "envs/preprod/terraform.tfstate"
    region         = "us-west-1"
    encrypt        = true
    dynamodb_table = "sourabh-2344312s-lock"
  }
}
