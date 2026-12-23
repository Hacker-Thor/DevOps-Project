# Cost and Security Review - Zero-Downtime Split-Brain Recovery

## Cost considerations
DynamoDB requests, storage, streams and backups may incur charges. A coordination table alone does not prevent stale application writes.

## Cost controls
- Do not deploy resources without reviewing estimated costs.
- Prefer local validation and local testing where possible.
- Identify resources that can create recurring charges.
- Review and remove approved test resources after testing.

## Security controls
- Never commit AWS access keys, passwords or tokens.
- Use IAM least privilege.
- Encrypt sensitive data where supported.
- Restrict public network access.
- Review security group rules.
- Protect Terraform state.

## Deployment approval
AWS deployment is not authorized by this documentation task. Obtain explicit approval before running terraform apply or creating AWS resources.

## Current deployment status
AWS deployment has not been completed or verified as part of this documentation update.

## Review checklist
- [ ] Cost impact reviewed.
- [ ] IAM permissions reviewed.
- [ ] Network exposure reviewed.
- [ ] Encryption reviewed.
- [ ] Deployment explicitly approved.
- [ ] Runtime behavior tested.
