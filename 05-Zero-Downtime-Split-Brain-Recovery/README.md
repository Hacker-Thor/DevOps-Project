# Zero-Downtime Split-Brain Recovery Foundation with Terraform

## Overview

This project defines a DynamoDB-based coordination-table foundation for a future distributed-system split-brain recovery design.

The configuration establishes a table with a composite key, point-in-time recovery, encryption and DynamoDB Streams. These are building blocks, not a complete leader election or automatic recovery implementation.

## Objectives

- Define a DynamoDB coordination table.
- Use a composite primary key.
- Configure on-demand billing.
- Enable point-in-time recovery.
- Enable server-side encryption.
- Enable DynamoDB Streams.
- Establish a foundation for future fencing and coordination logic.

## Architecture

```mermaid
flowchart TB
    AppA[Application Instance A]
    AppB[Application Instance B]

    subgraph DynamoDB["DynamoDB Coordination Table"]
        Entity[Partition Key - entity_id]
        Token[Sort Key - fencing_token]
        PITR[Point-in-Time Recovery]
        Encryption[Server-Side Encryption]
        Streams[DynamoDB Streams]
    end

    AppA -.->|"Future integration"| DynamoDB
    AppB -.->|"Future integration"| DynamoDB
    DynamoDB --> Entity
    DynamoDB --> Token
    DynamoDB --> PITR
    DynamoDB --> Encryption
    DynamoDB --> Streams
```

*The application connections are conceptual. No application integration or leader election is implemented.*

## Implemented Components

| Component | Purpose |
|---|---|
| DynamoDB table | Defines the coordination-table resource. |
| Partition key | Uses `entity_id` as a string key. |
| Sort key | Uses `fencing_token` as a numeric key. |
| Billing mode | Uses PAY_PER_REQUEST. |
| Point-in-time recovery | Enables DynamoDB recovery configuration. |
| Server-side encryption | Enables table encryption configuration. |
| DynamoDB Streams | Enables NEW_AND_OLD_IMAGES stream view. |

## Terraform Project Structure

- `providers.tf` - AWS provider configuration.
- `variables.tf` - Region and table-name variables.
- `main.tf` - DynamoDB table configuration.
- `outputs.tf` - Table name, ARN and stream ARN outputs.
- `terraform.tfvars.example` - Example configuration.
- `.terraform.lock.hcl` - Provider dependency lock file.
- `.gitignore` - Local file exclusions.

## Validation

Run from this project directory:

```bash
terraform init -backend=false -input=false
terraform fmt -check
terraform validate
```

**Local validation result:** Formatting and Terraform validation passed.

## Distributed Systems Considerations

- A fencing token must be generated and enforced by application logic.
- Coordination requires a well-defined ownership and lease model.
- Conditional writes and consistency behavior must be designed carefully.
- DynamoDB Streams alone do not implement split-brain detection or recovery.
- Application behavior must be tested during network partitions and failover.

## Limitations

- No leader election algorithm.
- No lease or heartbeat implementation.
- No application-level fencing enforcement.
- No automatic split-brain detection.
- No automatic recovery or reconciliation.
- No multi-region replication configuration.
- No demonstrated zero-downtime behavior.

## Future Enhancements

- Implement leader election and lease management.
- Add conditional writes and fencing-token enforcement.
- Integrate application instances with DynamoDB.
- Design failure detection and reconciliation.
- Test partition and recovery scenarios.
- Measure recovery behavior and document results.

## Current Status

**DynamoDB coordination-table foundation created and locally validated. Distributed coordination, automatic recovery and zero-downtime behavior NOT implemented or demonstrated.**

## Engineering documentation

- [Requirements](docs/requirements.md)
- [Architecture](docs/architecture.md)
- [Implementation roadmap](docs/implementation-roadmap.md)
- [Testing strategy](docs/testing-strategy.md)
- [Cost and security review](docs/cost-and-security.md)
