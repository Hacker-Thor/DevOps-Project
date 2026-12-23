# AWS Infrastructure with Terraform



## Overview



This project demonstrates Infrastructure as Code (IaC) using Terraform to define AWS networking infrastructure.



The goal is to build a structured, maintainable, and security-conscious AWS foundation using reusable Terraform configuration.



## Project Objectives



- Build AWS infrastructure using Terraform.

- Understand Infrastructure as Code principles.

- Configure VPC networking and subnet segmentation.

- Manage infrastructure through variables and outputs.

- Apply basic network security practices.

- Validate Terraform configuration before deployment.



## Technology Stack



| Technology | Purpose |

|---|---|

| Amazon Web Services (AWS) | Cloud platform |

| Terraform | Infrastructure as Code |

| HCL | Infrastructure configuration |

| Git and GitHub | Version control |

| PowerShell | Local development environment |



## Architecture



The Terraform configuration defines:



- **VPC:** Custom network with CIDR `10.10.0.0/16`.

- **Public Subnet:** `10.10.1.0/24`.

- **Private Subnet:** `10.10.2.0/24`.

- **Internet Gateway:** Internet gateway attached to the VPC.

- **Public Route Table:** Routes public subnet traffic through the Internet Gateway.

- **Private Route Table:** No internet or NAT route is configured.

- **Security Groups:** Separate security groups for public and private network components.



The current configuration uses one Availability Zone. It is a foundational networking implementation, not a highly available production architecture.



## Project Structure



```text

01-AWS-Infrastructure-with-Terraform/

|-- .gitignore

|-- .terraform.lock.hcl

|-- main.tf

|-- outputs.tf

|-- providers.tf

|-- variables.tf

|-- terraform.tfvars.example

`-- README.md

```



## Implementation



- `providers.tf` - Terraform and AWS provider configuration.

- `main.tf` - VPC, subnets, routing, and security groups.

- `variables.tf` - Input variable definitions.

- `outputs.tf` - Infrastructure output definitions.

- `terraform.tfvars.example` - Example variable values.

- `.terraform.lock.hcl` - Provider dependency lock information.

- `.gitignore` - Excludes local state, credentials, and generated files.



## Local Validation



The following Terraform operations were completed locally:



```powershell

terraform init -backend=false -input=false

terraform fmt

terraform validate

```



**Validation result:**



```text

Success! The configuration is valid.

```



## Security Considerations



- AWS credentials are not hardcoded in Terraform files.

- Terraform state files are excluded from version control.

- Sensitive variable files are excluded through `.gitignore`.

- Public and private subnets provide network segmentation.

- Security group ingress rules must be reviewed before deploying workloads.



**Cost consideration:** The public subnet is configured to assign public IPv4 addresses to launched instances. AWS may charge for public IPv4 addresses and other deployed resources.



## Current Limitations



- Only one Availability Zone is configured.

- No EC2 instances, NAT Gateway, Application Load Balancer, or RDS database are included.

- The private subnet has no configured internet or NAT route.

- Production deployment and security testing remain pending.

- High availability and disaster recovery are outside this project's current scope.



## Project Status



**Status: Terraform configuration created and locally validated.**



- Terraform initialization: Completed.

- Terraform formatting: Completed.

- Terraform validation: Passed.

- AWS infrastructure deployment: NOT completed.

- AWS resource verification: Pending.



No AWS infrastructure has been provisioned by this project so far.



## Future Improvements



- Add multi-Availability Zone networking.

- Implement controlled private subnet egress.

- Introduce IAM roles and policies.

- Add automated Terraform validation through CI/CD.

- Implement remote state management with appropriate access controls.

- Add deployment evidence after an approved deployment.



## Repository



GitHub: https://github.com/Hacker-Thor/DevOps-Project



---



**Note:** This project is an evolving infrastructure engineering portfolio project. Its documentation reflects the implementation and verification completed so far.


