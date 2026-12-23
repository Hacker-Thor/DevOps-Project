# Architecture - AWS Multi-Region High Availability

## Overview
Create a foundational network connection between two AWS regions.

## Existing architecture
Terraform definitions for primary and secondary VPCs, cross-region VPC peering request and acceptance, and routes in both VPC main route tables.

## Existing components
Primary VPC, secondary VPC, VPC peering connection, peering accepter and routes.

## Proposed architecture flow
The following is a target design, not a claim that every component has been implemented.

```text
Primary Region VPC <-> Cross-Region VPC Peering <-> Secondary Region VPC
```

## Current limitations
No deployed connectivity verification, Route 53 failover, health checks, application replication, database replication or automatic regional recovery.

## Security considerations
- Apply least-privilege access.
- Avoid exposing private resources unnecessarily.
- Protect credentials and state files.
- Review network access and encryption.

## Design principle
Keep the implementation modular, testable and documented. Expand the system in small verified stages.
