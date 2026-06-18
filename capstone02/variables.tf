variable "aws_region" {
  type        = string
  description = "The AWS region to deploy resources into."
  default     = "us-east-1"
}

variable "availability_zone" {
  type        = string
  description = "The target Availability Zone for the subnet and EC2 instance."
  default     = "us-east-1a"
}

variable "environment" {
  type        = string
  description = "Deployment environment name (e.g., dev, stage, prod)."

}

variable "project_name" {
  type        = string
  description = "The name of the project used for resource naming."
  default     = "capstone02"
}

variable "vpc_cidr" {
  type        = string
  description = "The CIDR block for the VPC."
  default     = "10.0.0.0/16"
}

variable "subnet_cidr" {
  type        = string
  description = "The CIDR block for the public subnet."
  default     = "10.0.1.0/24"
}

variable "instance_type" {
  type        = string
  description = "The EC2 instance type."
  default     = "t3.micro"
}
