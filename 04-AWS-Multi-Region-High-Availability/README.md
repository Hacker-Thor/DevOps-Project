# AWS Multi-Region Networking Foundation with Terraform

## Overview

This project defines a foundational multi-region AWS network configuration using Terraform.

It creates separate VPC definitions in two AWS regions and configures VPC peering resources and routes to establish a cross-region connectivity foundation.

## Objectives

- Define a primary AWS VPC.
- Define a secondary AWS VPC in another region.
- Use non-overlapping CIDR ranges.
- Configure cross-region VPC peering.
- Define routes between the VPC networks.
- Demonstrate multi-region infrastructure configuration using Terraform.

## Architecture

```mermaid
flowchart TB
    subgraph Primary["Primary Region - ap-south-1"]
        VPC1[VPC - 10.40.0.0/16]
        Request[VPC Peering Request]
        Route1[Route to 10.41.0.0/16]
        VPC1 --> Request
        VPC1 --> Route1
    end

    subgraph Secondary["Secondary Region - ap-southeast-1"]
        VPC2[VPC - 10.41.0.0/16]
        Accepter[VPC Peering Accepter]
        Route2[Route to 10.40.0.0/16]
        VPC2 --> Accepter
        VPC2 --> Route2
    end

    Request <--> Accepter
    Route1 -.-> VPC2
    Route2 -.-> VPC1
```

*Diagram represents the intended Terraform networking configuration, not verified cross-region connectivity.*

## Implemented Components

| Component | Purpose |
|---|---|
| Primary VPC | Defines the 10.40.0.0/16 network in ap-south-1. |
| Secondary VPC | Defines the 10.41.0.0/16 network in ap-southeast-1. |
| AWS provider configurations | Define regional provider configurations. |
| VPC peering request | Defines the cross-region peering request. |
| VPC peering accepter | Defines acceptance of the peering request. |
| Route resources | Define routes between the two VPC CIDR ranges. |

## Terraform Project Structure

- `providers.tf` - Primary and secondary AWS provider configuration.
- `variables.tf` - Regional and network variables.
- `main.tf` - VPC, peering and routing resources.
- `outputs.tf` - Infrastructure outputs.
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

## Networking and Security Considerations

- VPC CIDR ranges must not overlap.
- VPC peering does not provide transitive routing.
- Security groups and network ACLs must permit required traffic.
- Peering routes alone do not prove application connectivity.
- Cross-region data transfer can incur AWS charges.

## Limitations

- No EC2 or application workloads.
- No database replication.
- No Route 53 health checks or DNS failover.
- No automated regional failover.
- No tested application availability.
- No live cross-region connectivity verification.

## Future Enhancements

- Deploy workloads in both regions.
- Implement health checks and DNS failover.
- Design database replication.
- Add monitoring and failover automation.
- Test regional failure and recovery scenarios.
- Document actual recovery objectives.

## Current Status

**Multi-region networking foundation created and locally validated. AWS deployment, cross-region connectivity testing and high-availability verification NOT completed.**

## Engineering documentation

- [Requirements](docs/requirements.md)
- [Architecture](docs/architecture.md)
- [Implementation roadmap](docs/implementation-roadmap.md)
- [Testing strategy](docs/testing-strategy.md)
- [Cost and security review](docs/cost-and-security.md)
