output "vpc_id" {
  value = aws_vpc.main.id
}

output "alb_dns_name" {
  value       = aws_lb.main.dns_name
  description = "Access the application at this URL"
}

output "rds_endpoint" {
  value       = aws_db_instance.main.endpoint
  description = "Database connection endpoint"
}

output "rds_port" {
  value = aws_db_instance.main.port
}

output "public_subnets" {
  value = aws_subnet.public[*].id
}

output "private_subnets" {
  value = aws_subnet.private[*].id
}
