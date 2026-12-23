\# AWS Three-Tier Architecture



\## Overview



This project demonstrates a traditional three-tier application architecture on AWS, separating the presentation, application, and database layers.



The design focuses on scalability, availability, security, and controlled communication between application components.



\## Objectives



\- Understand three-tier cloud architecture.

\- Separate web, application, and database layers.

\- Configure network segmentation using public and private subnets.

\- Apply security controls between tiers.

\- Understand load balancing and auto scaling.

\- Design for availability and maintainability.



\## Technology Stack



\- \*\*Cloud Provider:\*\* Amazon Web Services (AWS)

\- \*\*Networking:\*\* Amazon VPC, Subnets, Route Tables

\- \*\*Compute:\*\* Amazon EC2

\- \*\*Load Balancing:\*\* Application Load Balancer (ALB)

\- \*\*Database:\*\* Amazon RDS

\- \*\*Security:\*\* Security Groups, IAM

\- \*\*Infrastructure as Code:\*\* Terraform

\- \*\*Version Control:\*\* Git and GitHub



\## Architecture



The planned architecture consists of three layers:



\### 1. Presentation Layer

\- Application Load Balancer.

\- Web servers running on EC2.

\- Public subnet access.



\### 2. Application Layer

\- Application servers running on EC2.

\- Private subnet deployment.

\- Receives requests from the presentation layer.



\### 3. Database Layer

\- Amazon RDS.

\- Private subnet deployment.

\- Database access restricted to the application layer.



\## Implementation



1\. Design the VPC and subnet structure.

2\. Configure public and private subnets.

3\. Deploy the Application Load Balancer.

4\. Configure web and application instances.

5\. Deploy the database layer.

6\. Configure security groups and IAM permissions.

7\. Test communication between the three layers.

8\. Validate application availability.



\## Security Considerations



\- Keep database resources in private subnets.

\- Restrict database access to application servers.

\- Use least-privilege IAM policies.

\- Avoid exposing application servers directly to the internet.

\- Enable appropriate logging and monitoring.



\## Testing and Evidence



Evidence will be added after implementation:



\- VPC and subnet configuration.

\- Load balancer health checks.

\- Application connectivity.

\- Database connectivity.

\- Security group validation.



\## Project Status



\*\*Status:\*\* Planned — implementation not yet completed.



This repository will be updated as the project progresses.

