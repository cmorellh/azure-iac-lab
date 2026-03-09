# Azure IaC Lab — Claude Code Context

## Purpose
Azure IaC portfolio lab — Microsoft ecosystem showcase for enterprise integration roles
(e.g., Pharos Solutions Inc / PSI OneConnect platform).

This repo demonstrates hands-on Azure/Terraform skills to complement AWS-centric experience.
It is referenced in the `microsoft-enterprise-engineer` resume as a portfolio project.

## Architecture
Modular Terraform project deploying a complete Azure environment:

```
Resource Group → VNet + Subnet → NSG (SSH/HTTP/HTTPS) → Azure VM (Ubuntu 22.04)
                                                       → Key Vault + Managed Identity
```

## Modules
| Module | Azure Resource | AWS Equivalent |
|--------|---------------|----------------|
| `resource_group` | Resource Group | (no direct equivalent) |
| `vnet` | VNet + Subnet | VPC + Subnet |
| `nsg` | NSG + subnet association | Security Group |
| `vm` | Linux VM + NIC + Public IP | EC2 + ENI + EIP |
| `keyvault` | Key Vault + Secret | SSM SecureString / Secrets Manager |

## Provider & Auth
- Provider: `azurerm ~> 3.0`
- Auth: `az login` (interactive) OR `ARM_CLIENT_ID` / `ARM_CLIENT_SECRET` / `ARM_TENANT_ID` / `ARM_SUBSCRIPTION_ID` env vars
- Terraform version: >= 1.0

## AWS → Azure Translation
Full mapping table: `docs/AWS_AZURE_MAPPING.md`

Key equivalents used in this lab:
- EC2 = Azure VM
- VPC = VNet
- Security Group = NSG
- SSM SecureString = Key Vault Secret
- IAM Instance Profile = System-assigned Managed Identity
- CloudWatch = Azure Monitor
- Lambda = Azure Functions

## Resume Connection
`microsoft-enterprise-engineer` resume (at `~/repo/resumes/2026/microsoft-enterprise-engineer/`)
references this repo as portfolio evidence of Azure/Terraform skills.

## No dedicated agent
Use general-purpose Claude Code or the main session for work in this repo.
