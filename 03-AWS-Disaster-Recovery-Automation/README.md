# AWS Disaster Recovery Foundation with Terraform

## Objective
Define backup storage and a scheduled AWS Backup plan.

## Implemented
- Encrypted S3 backup bucket.
- S3 versioning and public-access protection.
- Lifecycle transition and retention rules.
- AWS Backup vault.
- Daily AWS Backup plan with a 35-day recovery-point lifecycle.

## Important limitations
- No AWS Backup selection or resource assignment is configured.
- The plan does not automatically back up resources until a selection and suitable IAM role are added.
- Cross-region copy, restore automation, recovery testing and RTO/RPO validation are NOT implemented.
- S3 and AWS Backup storage and operations can incur charges.

## Validation
Run `terraform init -backend=false`, `terraform fmt`, and `terraform validate`.

## Status
Backup infrastructure foundation defined. Disaster recovery execution NOT completed.
