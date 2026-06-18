output "vpc_id" {
  description = "The ID of the created VPC."
  value       = aws_vpc.main.id
}

output "public_subnet_id" {
  description = "The ID of the public subnet."
  value       = aws_subnet.public.id
}

output "ec2_public_ip" {
  description = "The public IP address assigned to the EC2 instance."
  value       = aws_instance.web_server.public_ip
}

output "ec2_instance_id" {
  description = "The ID of the EC2 instance."
  value       = aws_instance.web_server.id
}
