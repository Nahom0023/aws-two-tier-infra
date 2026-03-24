# AWS Two-Tier Infrastructure Automation

Production-grade AWS infrastructure provisioned entirely with Terraform. Features a VPC with public/private subnets, Application Load Balancer, EC2 auto-scaling group, and RDS PostgreSQL with automated backups.

## Architecture

Internet > ALB (public subnet) > EC2 Auto Scaling Group (private subnet) > RDS PostgreSQL (private subnet)

## Infrastructure Components

- VPC with 2 public and 2 private subnets across 2 AZs
- Internet Gateway and NAT Gateway
- Application Load Balancer with health checks
- EC2 Auto Scaling Group (min 1, max 4, target CPU 70%)
- RDS PostgreSQL 15 with encrypted storage and 7-day backups
- Security groups enforcing least-privilege access

## Security Design

- EC2 instances in private subnets — no direct internet access
- RDS in private subnets — only accessible from EC2
- ALB is the only public-facing component
- Security group chain: Internet > ALB > EC2 > RDS
- Encrypted database storage
- NAT Gateway for outbound-only internet access from private subnets

## Tech Stack

- Infrastructure as Code: Terraform
- Cloud: AWS (VPC, ALB, EC2, RDS, ASG, NAT, IGW, ACM)
- Database: PostgreSQL 15
- Compute: Amazon Linux 2023
- Networking: Custom VPC, public/private subnets, route tables

## Usage

cd terraform
terraform init
terraform validate
terraform plan
terraform apply

## Teardown

terraform destroy

## Variables

All configurable via variables.tf:
- Region, VPC CIDR, subnet CIDRs
- Instance types for EC2 and RDS
- Auto-scaling min/max/desired
- Database credentials

## Cost Estimate

Running: ~$2-3/hr (NAT, ALB, EC2, RDS)
Tip: Deploy, screenshot, destroy. Under $1 for a 15-min session.

## Author

Nahom Gebru - DevOps Engineer
- Website: nahomgebru.com
- LinkedIn: linkedin.com/in/nahom-gebru-1473a1269
