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
output "private_subnet_a_id" {
  description = "ID of private subnet A"
  value       = aws_subnet.private_subnet_a.id
}

output "private_subnet_b_id" {
  description = "ID of private subnet B"
  value       = aws_subnet.private_subnet_b.id
}

output "private_route_table_id" {
  description = "ID of private route table"
  value       = aws_route_table.private_route_table.id
}

output "database_security_group_id" {
  description = "ID of database security group"
  value       = aws_security_group.database_sg.id
}

output "database_subnet_group_name" {
  description = "Name of RDS subnet group"
  value       = aws_db_subnet_group.database_subnet_group.name
}

output "database_endpoint" {
  description = "PostgreSQL RDS endpoint"
  value       = aws_db_instance.order_management.address
}

output "database_port" {
  description = "PostgreSQL database port"
  value       = aws_db_instance.order_management.port
}

output "database_name" {
  description = "Order Management database name"
  value       = aws_db_instance.order_management.db_name
}

output "database_secret_arn" {
  description = "Secrets Manager ARN for database credentials"
  value       = aws_db_instance.order_management.master_user_secret[0].secret_arn
}
