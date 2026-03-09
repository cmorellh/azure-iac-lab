# AWS → Azure Service Mapping

Reference table for translating AWS experience to Azure equivalents.
Used as supporting context for the `microsoft-enterprise-engineer` resume.

## Compute

| AWS Service | Azure Equivalent | Notes |
|---|---|---|
| EC2 | Azure Virtual Machines | VM sizes: t2.micro ≈ Standard_B1s |
| ECS / Fargate | Azure Container Apps / ACI | Serverless containers |
| ECR | Azure Container Registry (ACR) | Private container image registry |
| Lambda | Azure Functions | Serverless compute, event-driven |
| Elastic Beanstalk | Azure App Service | PaaS for web apps |
| AWS Batch | Azure Batch | HPC / batch workloads |

## Networking

| AWS Service | Azure Equivalent | Notes |
|---|---|---|
| VPC | Virtual Network (VNet) | Isolated network boundary |
| Subnet | Subnet | Same concept |
| Security Group | Network Security Group (NSG) | Stateful firewall rules |
| Network ACL | NSG (subnet-level) | Azure uses NSGs at both NIC and subnet level |
| Route Table | Route Table | Custom routing |
| Internet Gateway | Azure handles this implicitly | No separate resource needed |
| NAT Gateway | NAT Gateway | Outbound internet for private subnets |
| VPN Gateway | Azure VPN Gateway | Site-to-site VPN |
| Direct Connect | ExpressRoute | Dedicated private connectivity |
| Route 53 | Azure DNS | DNS hosting and resolution |
| ELB / ALB | Azure Load Balancer / Application Gateway | L4 vs L7 load balancing |

## Storage

| AWS Service | Azure Equivalent | Notes |
|---|---|---|
| S3 | Azure Blob Storage | Object storage |
| EBS | Azure Managed Disks | Block storage for VMs |
| EFS | Azure Files | Managed NFS / SMB file shares |
| Glacier | Azure Blob Archive tier | Cold storage |
| Storage Gateway | Azure StorSimple / File Sync | Hybrid storage |

## Databases

| AWS Service | Azure Equivalent | Notes |
|---|---|---|
| RDS (PostgreSQL) | Azure Database for PostgreSQL | Managed relational DB |
| RDS (MySQL) | Azure Database for MySQL | Managed MySQL |
| Aurora | Azure SQL Managed Instance | High-performance managed SQL |
| DynamoDB | Azure Cosmos DB | NoSQL, multi-model |
| ElastiCache (Redis) | Azure Cache for Redis | In-memory cache |

## Security & Identity

| AWS Service | Azure Equivalent | Notes |
|---|---|---|
| IAM Role | Managed Identity | No credentials stored on resource |
| IAM Policy | Azure RBAC Role Assignment | Permission grants |
| AWS SSM SecureString | Azure Key Vault Secret | Encrypted secret storage |
| AWS Secrets Manager | Azure Key Vault Secret | Secret rotation + access policies |
| AWS KMS | Azure Key Vault Key | Encryption key management |
| AWS Cognito | Azure Active Directory B2C | User auth / identity pools |
| AWS Organizations | Azure Management Groups | Multi-account / multi-subscription governance |
| SCPs | Azure Policy | Organizational guardrails |

## Monitoring & Operations

| AWS Service | Azure Equivalent | Notes |
|---|---|---|
| CloudWatch Logs | Azure Monitor Logs (Log Analytics) | Centralized logging |
| CloudWatch Metrics | Azure Monitor Metrics | Resource telemetry |
| CloudWatch Alarms | Azure Monitor Alerts | Threshold-based alerting |
| CloudTrail | Azure Activity Log | API audit trail |
| AWS Config | Azure Policy + Azure Resource Graph | Compliance and configuration tracking |
| X-Ray | Azure Application Insights | Distributed tracing |
| Grafana (self-hosted) | Azure Managed Grafana | Visualization layer |

## Developer Tools & CI/CD

| AWS Service | Azure Equivalent | Notes |
|---|---|---|
| CodeBuild | Azure Pipelines (Build) | CI build runner |
| CodePipeline | Azure Pipelines | Full CI/CD pipeline |
| CodeDeploy | Azure Pipelines / GitHub Actions | Deployment automation |
| CloudFormation | Azure Resource Manager (ARM) / Bicep | Native IaC |
| Terraform | Terraform (azurerm provider) | Cloud-agnostic IaC — used in this lab |

## Terraform Providers

| Context | Provider |
|---|---|
| AWS | `hashicorp/aws` |
| Azure | `hashicorp/azurerm` |
| Azure AD | `hashicorp/azuread` |

## This Lab Covers

```
Resource Group    — no AWS equivalent; Azure organizational container
VNet + Subnet     — AWS: VPC + Subnet
NSG               — AWS: Security Group
Azure VM          — AWS: EC2 (Ubuntu 22.04 LTS, Standard_B1s)
Public IP         — AWS: Elastic IP
Key Vault         — AWS: SSM SecureString / Secrets Manager
Managed Identity  — AWS: IAM Instance Profile / EC2 Role
```
