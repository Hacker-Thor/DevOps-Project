# Architecture - Zero-Downtime Split-Brain Recovery

## Overview
Build a distributed coordination and fencing system to prevent conflicting leaders from writing protected data.

## Existing architecture
Terraform foundation for a DynamoDB coordination table with a composite key, on-demand billing, point-in-time recovery, encryption and streams.

## Existing components
DynamoDB coordination table, entity identifier, fencing token, point-in-time recovery, encryption and streams.

## Proposed architecture flow
The following is a target design, not a claim that every component has been implemented.

```text
Node A / Node B -> Leader Election -> Lease and Heartbeat -> Fencing Token -> Protected Write Validation
```

## Current limitations
No completed leader election, heartbeat and lease implementation, application-level fencing enforcement, partition simulation, automatic recovery or demonstrated zero downtime.

## Security considerations
- Apply least-privilege access.
- Avoid exposing private resources unnecessarily.
- Protect credentials and state files.
- Review network access and encryption.

## Design principle
Keep the implementation modular, testable and documented. Expand the system in small verified stages.
