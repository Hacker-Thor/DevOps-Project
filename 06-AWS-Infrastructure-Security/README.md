# AWS Infrastructure Security with Terraform

## Objective
Define foundational AWS security controls using Infrastructure as Code.

## Implemented
- Amazon GuardDuty detector definition.
- Account-level S3 public-access block.
- AWS account identity data lookup.

## Security considerations
- GuardDuty usage can incur charges depending on monitored data and features.
- Account-level S3 public-access settings affect buckets across the account.
- Review organizational requirements before applying account-wide controls.
- Additional controls such as CloudTrail, AWS Config, Security Hub, IAM least privilege and alert delivery remain future work.

## Validation
Run `terraform init -backend=false`, `terraform fmt`, and `terraform validate`.

## Status
Security control configuration defined. AWS deployment and security verification NOT completed.
