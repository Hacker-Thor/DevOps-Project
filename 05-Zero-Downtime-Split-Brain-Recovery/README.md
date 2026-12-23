# Zero-Downtime Split-Brain Recovery Foundation

## Objective
Build a foundation for coordinating state and fencing tokens in a distributed system.

## Technology Stack
- AWS DynamoDB
- Terraform
- AWS Infrastructure as Code

## Implemented
- DynamoDB coordination table.
- Composite primary key using entity_id and fencing_token.
- On-demand billing mode.
- Server-side encryption.
- Point-in-time recovery.
- DynamoDB Streams with NEW_AND_OLD_IMAGES.

## Architecture Concept
The coordination table provides a foundation for storing entity coordination records and fencing-token values.

A future application can use conditional writes and token validation to help prevent stale leaders from modifying protected resources.

## Current Limitations
- No leader-election algorithm implemented.
- No lease management or heartbeat mechanism.
- No application-level fencing-token enforcement.
- No automatic split-brain detection or recovery.
- No multi-region replication or failover.
- Zero-downtime recovery has NOT been demonstrated.

## Validation
- Terraform formatting completed.
- Terraform initialization completed.
- Terraform validation successful.

## Cost and Security
- No AWS resources have been deployed.
- DynamoDB on-demand requests, storage and point-in-time recovery can incur charges if deployed.
- Review access policies and recovery requirements before deployment.

## Project Status
DynamoDB coordination foundation created and locally validated.

Automated split-brain recovery and AWS deployment NOT completed.