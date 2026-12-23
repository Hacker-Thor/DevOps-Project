\# AWS Multi-Region Networking Foundation with Terraform



\## Objective

Build a foundation for private connectivity between two AWS regions.



\## Architecture

\- Primary region: ap-south-1

\- Secondary region: ap-southeast-1

\- Primary VPC: 10.40.0.0/16

\- Secondary VPC: 10.41.0.0/16

\- Cross-region VPC peering.

\- Peering acceptance in the secondary region.

\- Routes in both VPC main route tables.



\## Implemented

\- Two regional VPC definitions.

\- Non-overlapping CIDR ranges.

\- Cross-region VPC peering connection.

\- Routes for communication between the VPC CIDR ranges.



\## Current limitations

\- No EC2 instances, load balancers or databases.

\- No Route 53 failover or health checks.

\- No automated application failover.

\- No data replication or consistency design.

\- VPC peering is not transitive.

\- Network connectivity has not been tested in AWS.



\## Validation

\- Terraform formatting completed.

\- Terraform initialization completed.

\- Terraform validation successful.



\## Cost and Security

\- No AWS resources have been deployed.

\- VPC resources can incur charges if deployed in applicable configurations.

\- Review network access and routing before deployment.



\## Project Status

Terraform multi-region networking foundation created and locally validated.



AWS deployment and connectivity testing NOT completed.

