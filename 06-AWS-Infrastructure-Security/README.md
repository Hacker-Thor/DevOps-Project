# AWS Infrastructure Security with Terraform

## Overview

This project defines foundational AWS security controls using Terraform Infrastructure as Code (IaC).

It demonstrates how AWS security services and account-level protections can be represented as version-controlled infrastructure configuration.

## Objectives

- Define an Amazon GuardDuty detector.
- Configure account-level Amazon S3 public-access protections.
- Retrieve AWS account identity information using a Terraform data source.
- Demonstrate foundational cloud security configuration through Terraform.

## Architecture

```mermaid
flowchart TB
    Account[AWS Account]

    subgraph Controls["Security Configuration"]
        GuardDuty[Amazon GuardDuty Detector]
        S3Block[S3 Account-Level Public Access Block]
        Identity[AWS Account Identity Data Lookup]
    end

    Account --> GuardDuty
    Account --> S3Block
    Account --> Identity
```

*Diagram represents Terraform resource and data-source definitions, not deployed or operationally verified controls.*

## Implemented Components

| Component | Purpose |
|---|---|
| Amazon GuardDuty | Defines an account-level threat detection configuration. |
| S3 account-level public access block | Defines protections against public S3 access across the account. |
| AWS caller identity | Retrieves AWS account and identity information. |

## Terraform Project Structure

- `providers.tf` - AWS provider configuration.
- `variables.tf` - Configurable input variables.
- `main.tf` - Security resources and identity data lookup.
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

These commands validate Terraform formatting and configuration structure. They do not prove that AWS security controls were deployed or are operational.

## Security and Cost Considerations

- GuardDuty usage can incur charges depending on monitored data, features and region.
- Account-level S3 public-access settings can affect buckets across the AWS account.
- Review organizational requirements before applying account-wide controls.
- Review IAM permissions and account-level impact before deployment.
- Security configurations should be tested before production use.

## Limitations

The following controls remain future work:

- AWS CloudTrail audit logging.
- AWS Config compliance monitoring.
- AWS Security Hub integration.
- IAM least-privilege policy design.
- Security finding alert delivery.
- Operational security testing.

## Future Enhancements

- Configure CloudTrail and centralized audit logging.
- Add AWS Config rules.
- Integrate Security Hub.
- Define least-privilege IAM policies.
- Configure security notifications.
- Test security controls and document findings.

## Current Status

**Security control configuration defined and locally validated. AWS deployment and security verification NOT completed.**

## Engineering documentation

- [Requirements](docs/requirements.md)
- [Architecture](docs/architecture.md)
- [Implementation roadmap](docs/implementation-roadmap.md)
- [Testing strategy](docs/testing-strategy.md)
- [Cost and security review](docs/cost-and-security.md)
