# Requirements - Zero-Downtime Split-Brain Recovery

## Project objective
Build a distributed coordination and fencing system to prevent conflicting leaders from writing protected data.

## Existing foundation
Terraform foundation for a DynamoDB coordination table with a composite key, on-demand billing, point-in-time recovery, encryption and streams.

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
No completed leader election, heartbeat and lease implementation, application-level fencing enforcement, partition simulation, automatic recovery or demonstrated zero downtime.

## Acceptance criteria
- Configuration passes Terraform formatting and validation where applicable.
- Project documentation matches the actual implementation.
- Tests and evidence are available for implemented behavior.
- AWS deployment is claimed only when deployment has been performed and verified.
