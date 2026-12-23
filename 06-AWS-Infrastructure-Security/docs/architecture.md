# Architecture - AWS Infrastructure Security

## Overview
Establish foundational AWS account security controls.

## Existing architecture
Terraform definitions for GuardDuty detection and account-level S3 public access blocking, with AWS account identity lookup.

## Existing components
GuardDuty detector, S3 account-level public access block and AWS account identity data source.

## Proposed architecture flow
The following is a target design, not a claim that every component has been implemented.

```text
AWS Account -> Security Controls -> Detection -> Findings -> Alerting -> Incident Response
```

## Current limitations
No deployed security findings, CloudTrail integration, AWS Config rules, Security Hub aggregation, alert delivery or tested incident response.

## Security considerations
- Apply least-privilege access.
- Avoid exposing private resources unnecessarily.
- Protect credentials and state files.
- Review network access and encryption.

## Design principle
Keep the implementation modular, testable and documented. Expand the system in small verified stages.
