# AWS Infrastructure with Terraform

## Overview

This project defines a foundational AWS network infrastructure using Terraform Infrastructure as Code (IaC).

It demonstrates VPC creation, public and private subnet separation, internet gateway configuration, route tables and security group foundations.

## Objectives

- Build a reusable AWS VPC foundation.
- Separate public and private network segments.
- Configure public internet routing.
- Define security groups for network access control.
- Manage infrastructure through Terraform.

## Architecture

```mermaid
flowchart TB
    Internet((Internet))
    IGW[Internet Gateway]
    VPC[VPC - 10.10.0.0/16]

    subgraph Public["Public Subnet - 10.10.1.0/24"]
        PublicRT[Public Route Table]
        PublicSG[Public Security Group]
    end

    subgraph Private["Private Subnet - 10.10.2.0/24"]
        PrivateRT[Private Route Table]
        PrivateSG[Private Security Group]
    end

    Internet --> IGW
    IGW --> PublicRT
    VPC --> Public
    VPC --> Private
```

*Diagram represents the Terraform configuration, not deployed AWS resources.*

## Implemented Components

| Component | Purpose |
|---|---|
| VPC | Defines the 10.10.0.0/16 network. |
| Public subnet | Defines the 10.10.1.0/24 public network. |
| Private subnet | Defines the 10.10.2.0/24 private network. |
| Internet Gateway | Provides an internet gateway attachment to the VPC. |
| Public route table | Defines the public internet route. |
| Private route table | Provides a separate private routing foundation. |
| Security groups | Define separate public and private network access controls. |

## Terraform Project Structure

- `providers.tf` - Terraform and AWS provider configuration.
- `variables.tf` - Configurable input variables.
- `main.tf` - AWS infrastructure resources.
- `outputs.tf` - Infrastructure output definitions.
- `terraform.tfvars.example` - Example variable values.
- `.terraform.lock.hcl` - Provider dependency lock file.
- `.gitignore` - Excludes local Terraform files and sensitive files.

## Validation

Run from this project directory:

```bash
terraform init -backend=false -input=false
terraform fmt -check
terraform validate
```

**Local validation result:** Formatting and Terraform validation passed.

## Security and Cost Considerations

- The private subnet has no NAT Gateway or internet egress route.
- Security group rules should be reviewed before production use.
- Public IPv4 addresses and deployed AWS resources may incur charges.
- No workloads are included in the current configuration.

## Limitations

- One Availability Zone only.
- No EC2 instances, application load balancer or RDS database.
- No NAT Gateway.
- No demonstrated high availability or production deployment.
- No AWS connectivity or live infrastructure testing.

## Future Enhancements

- Add private subnet egress where required.
- Introduce application and database tiers.
- Add load balancing and compute resources.
- Add remote Terraform state and state locking.
- Implement deployment and infrastructure testing.

## Current Status

**Terraform configuration created and locally validated. AWS deployment and live infrastructure verification NOT completed.**

## Engineering documentation

- [Requirements](docs/requirements.md)
- [Architecture](docs/architecture.md)
- [Implementation roadmap](docs/implementation-roadmap.md)
- [Testing strategy](docs/testing-strategy.md)
- [Cost and security review](docs/cost-and-security.md)
