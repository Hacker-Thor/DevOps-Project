# Testing Strategy - Zero-Downtime Split-Brain Recovery

## 1. Static validation
- Run terraform fmt -check.
- Run terraform validate after initialization.
- Review Terraform variables and outputs.
- Run git diff --check.

## 2. Configuration review
- Check resource names and dependencies.
- Review security groups and access boundaries.
- Review encryption and data protection settings.
- Check for accidental secrets.

## 3. Functional testing
- Create test cases for each implemented feature.
- Define expected results before testing.
- Record actual results and failures.
- Retest after fixing defects.

## 4. Runtime testing
Runtime testing requires a running implementation or deployed infrastructure. It has not been demonstrated merely by Terraform validation.

## 5. Evidence
Keep command output, test reports, screenshots and relevant logs in the repository where appropriate.

## Current testing limitations
No completed leader election, heartbeat and lease implementation, application-level fencing enforcement, partition simulation, automatic recovery or demonstrated zero downtime.

## Pass criteria
A test passes only when the expected result is observed and evidence is retained.
