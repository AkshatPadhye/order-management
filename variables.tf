variable "aws_region" {
  description = "AWS region for this project"
  type        = string
  default     = "eu-west-2"
}

variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "order-management"
}

variable "environment" {
  description = "Project environment"
  type        = string
  default     = "development"
}

variable "vpc_cidr" {
  description = "CIDR block for project VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR block for public subnet"
  type        = string
  default     = "10.0.1.0/24"
}
variable "database_port" {
  description = "Database port (5432 for PostgreSQL, 3306 for MySQL)"
  type        = number
  default     = 5432
}