# AWS Three-Tier Architecture with Terraform

## Objective
Build a segmented AWS network foundation for a three-tier application.

## Implemented
- One VPC across two available Availability Zones.
- Two public, two application and two database subnets.
- Internet Gateway and public routing.
- Separate web, application and database security groups.
- Application access restricted to the web security group.
- Database access restricted to the application security group.

## Current limitations
- EC2, load balancers and RDS are not defined.
- Application and database subnet route tables and NAT egress are not configured.
- No application has been deployed.
- Security group rules require production review.

## Validation
Run `terraform init -backend=false`, `terraform fmt`, and `terraform validate`.

## Status
Terraform network foundation created. AWS deployment NOT completed.
