# Requirements - AWS Three-Tier Architecture

## Project objective
Design a network foundation for a web, application and database tier.

## Existing foundation
VPC, public, application and database subnet definitions across two Availability Zones, Internet Gateway, public routing and tier security groups. Local Terraform validation has passed.

## Functional requirements
- Infrastructure and configuration must be version controlled.
- Terraform resources must use variables where appropriate.
- Resource names and outputs must be understandable.
- Changes must be reproducible from the documented project files.
- Testing evidence must be retained.

## Development environment
- Windows 10 or Windows 11.
- PowerShell 5.1 or later.
- Git and a GitHub account.
- Terraform CLI.
- AWS CLI for future AWS integration.
- Python and Docker where required by implementation.

## Non-functional requirements
- Security settings must be reviewed.
- Costs must be considered before deployment.
- Documentation must distinguish planned and completed features.
- No deployment may be described as successful without evidence.

## Out of scope or not yet implemented
No EC2 instances, Application Load Balancer, RDS database, NAT Gateway, application deployment or end-to-end tier connectivity testing.

## Acceptance criteria
- Configuration passes Terraform formatting and validation where applicable.
- Project documentation matches the actual implementation.
- Tests and evidence are available for implemented behavior.
- AWS deployment is claimed only when deployment has been performed and verified.
