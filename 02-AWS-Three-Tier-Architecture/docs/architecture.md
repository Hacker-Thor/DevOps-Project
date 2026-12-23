# Architecture - AWS Three-Tier Architecture

## Overview
Design a network foundation for a web, application and database tier.

## Existing architecture
VPC, public, application and database subnet definitions across two Availability Zones, Internet Gateway, public routing and tier security groups. Local Terraform validation has passed.

## Existing components
VPC, six subnet definitions, two Availability Zones, Internet Gateway, public route table and web, application and database security groups.

## Proposed architecture flow
The following is a target design, not a claim that every component has been implemented.

```text
Internet -> Public Web Tier -> Private Application Tier -> Private Database Tier
```

## Current limitations
No EC2 instances, Application Load Balancer, RDS database, NAT Gateway, application deployment or end-to-end tier connectivity testing.

## Security considerations
- Apply least-privilege access.
- Avoid exposing private resources unnecessarily.
- Protect credentials and state files.
- Review network access and encryption.

## Design principle
Keep the implementation modular, testable and documented. Expand the system in small verified stages.
