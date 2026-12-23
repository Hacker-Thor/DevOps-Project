# AWS Three-Tier Architecture with Terraform

## Overview

This project defines the foundational AWS network layout for a three-tier architecture using Terraform.

It separates public, application and database subnet groups across two Availability Zones to establish a network foundation for a future web application.

## Objectives

- Create an AWS VPC.
- Divide the network into public, application and database subnet tiers.
- Distribute subnet groups across two Availability Zones.
- Define security groups for tier-based access control.
- Manage the network configuration using Terraform.

## Architecture

```mermaid
flowchart TB
    Internet((Internet))
    IGW[Internet Gateway]
    VPC[VPC - 10.20.0.0/16]

    Internet --> IGW
    IGW --> PublicRT[Public Route Table]

    subgraph AZ1["Availability Zone 1"]
        P1[Public Subnet]
        A1[Application Subnet]
        D1[Database Subnet]
    end

    subgraph AZ2["Availability Zone 2"]
        P2[Public Subnet]
        A2[Application Subnet]
        D2[Database Subnet]
    end

    VPC --> P1
    VPC --> A1
    VPC --> D1
    VPC --> P2
    VPC --> A2
    VPC --> D2

    PublicRT --> P1
    PublicRT --> P2
```

*Diagram shows the intended network layout defined by Terraform. It does not represent a deployed application.*

## Implemented Components

| Component | Purpose |
|---|---|
| VPC | Defines the 10.20.0.0/16 network. |
| Public subnets | Two public subnet definitions across two Availability Zones. |
| Application subnets | Two application subnet definitions. |
| Database subnets | Two database subnet definitions. |
| Internet Gateway | Defines internet gateway attachment. |
| Public route table | Defines public subnet internet routing. |
| Security groups | Defines web, application and database access-control foundations. |

## Terraform Project Structure

- `providers.tf` - AWS provider configuration.
- `variables.tf` - Network and infrastructure variables.
- `main.tf` - VPC, subnet, routing and security group resources.
- `outputs.tf` - Terraform outputs.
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

## Security Considerations

- Review security group ingress and egress rules before deployment.
- Application and database subnet routing must be designed before workloads are deployed.
- Avoid exposing database services directly to the internet.
- NAT Gateway, load balancing and deployed workloads can introduce additional AWS costs.

## Limitations

- No EC2 instances or application workloads.
- No Application Load Balancer.
- No RDS database.
- No NAT Gateway.
- Application and database routing are not fully implemented.
- Two subnet groups across two Availability Zones do not by themselves establish application high availability.

## Future Enhancements

- Add an Application Load Balancer.
- Deploy web and application compute tiers.
- Introduce RDS in private database subnets.
- Design private subnet routing and egress.
- Add health checks, monitoring and deployment tests.

## Current Status

**Three-tier network foundation created and locally validated. Application deployment, AWS deployment and live infrastructure testing NOT completed.**

## Engineering documentation

- [Requirements](docs/requirements.md)
- [Architecture](docs/architecture.md)
- [Implementation roadmap](docs/implementation-roadmap.md)
- [Testing strategy](docs/testing-strategy.md)
- [Cost and security review](docs/cost-and-security.md)
