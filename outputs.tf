output "vpc_id" {
  description = "ID of the project VPC"
  value       = aws_vpc.project_vpc.id
}

output "vpc_cidr" {
  description = "CIDR block of the VPC"
  value       = aws_vpc.project_vpc.cidr_block
}

output "public_subnet_id" {
  description = "ID of the public subnet"
  value       = aws_subnet.public_subnet.id
}

output "availability_zone" {
  description = "Availability Zone used by the public subnet"
  value       = aws_subnet.public_subnet.availability_zone
}

output "internet_gateway_id" {
  description = "ID of the Internet Gateway"
  value       = aws_internet_gateway.project_igw.id
}