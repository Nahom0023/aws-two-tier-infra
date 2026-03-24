variable "region" {
  description = "AWS region"
  default     = "eu-central-1"
}

variable "project_name" {
  description = "Project name for tagging"
  default     = "two-tier-app"
}

variable "vpc_cidr" {
  description = "VPC CIDR block"
  default     = "10.0.0.0/16"
}

variable "public_subnets" {
  description = "Public subnet CIDRs"
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnets" {
  description = "Private subnet CIDRs"
  default     = ["10.0.10.0/24", "10.0.11.0/24"]
}

variable "instance_type" {
  description = "EC2 instance type"
  default     = "t3.micro"
}

variable "db_instance_class" {
  description = "RDS instance class"
  default     = "db.t3.micro"
}

variable "db_name" {
  description = "Database name"
  default     = "appdb"
}

variable "db_username" {
  description = "Database master username"
  default     = "dbadmin"
}

variable "db_password" {
  description = "Database master password"
  default     = "ChangeMe123!"
  sensitive   = true
}

variable "min_instances" {
  description = "Minimum EC2 instances in ASG"
  default     = 1
}

variable "max_instances" {
  description = "Maximum EC2 instances in ASG"
  default     = 4
}

variable "desired_instances" {
  description = "Desired EC2 instances in ASG"
  default     = 2
}
