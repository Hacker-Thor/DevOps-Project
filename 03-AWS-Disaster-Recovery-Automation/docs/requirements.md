# Requirements - AWS Disaster Recovery Automation

## Project objective
Create a foundation for protected backups and a future recovery workflow.

## Existing foundation
Terraform definitions for an S3 backup bucket with versioning, encryption, public access blocking and lifecycle configuration, plus an AWS Backup vault and daily backup plan.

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
No backup selection, operational IAM role, cross-region copy, restore automation, recovery test or verified recovery time and recovery point objectives.

## Acceptance criteria
- Configuration passes Terraform formatting and validation where applicable.
- Project documentation matches the actual implementation.
- Tests and evidence are available for implemented behavior.
- AWS deployment is claimed only when deployment has been performed and verified.
