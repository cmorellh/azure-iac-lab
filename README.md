# Azure IaC Lab

Terraform infrastructure-as-code lab for the Microsoft Azure ecosystem.
Built as portfolio evidence of Azure/Terraform skills for enterprise integration roles.

## What This Deploys

```
┌─────────────────────────────────────────────┐
│  Resource Group: azure-iac-lab-rg           │
│                                             │
│  ┌─────────────────────────────────────┐   │
│  │  VNet: 10.0.0.0/16                 │   │
│  │  Subnet: 10.0.1.0/24              │   │
│  │  NSG: SSH(22), HTTP(80), HTTPS(443)│   │
│  │                                    │   │
│  │  ┌────────────────────────────┐   │   │
│  │  │  Azure VM (Ubuntu 22.04)   │   │   │
│  │  │  Size: Standard_B1s        │   │   │
│  │  │  Public IP (Static)        │   │   │
│  │  │  Managed Identity ──────┐  │   │   │
│  │  └────────────────────────-┘  │   │   │
│  └──────────────────────────────-┘   │   │
│                                      ▼   │
│  ┌─────────────────────────────────────┐ │
│  │  Key Vault                          │ │
│  │  Secret: vm-admin-password          │ │
│  │  Access: VM Managed Identity (read) │ │
│  └─────────────────────────────────────┘ │
└─────────────────────────────────────────────┘
```

## AWS → Azure Equivalents

| AWS | Azure | This Lab |
|-----|-------|----------|
| VPC | Virtual Network (VNet) | `modules/vnet` |
| Subnet | Subnet | `modules/vnet` |
| Security Group | NSG | `modules/nsg` |
| EC2 | Azure VM | `modules/vm` |
| Elastic IP | Public IP (Static) | `modules/vm` |
| IAM Instance Profile | Managed Identity | `modules/vm` |
| SSM SecureString | Key Vault Secret | `modules/keyvault` |

Full mapping: [docs/AWS_AZURE_MAPPING.md](docs/AWS_AZURE_MAPPING.md)

## Prerequisites

- [Terraform](https://www.terraform.io/downloads) >= 1.0
- [Azure CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli) installed
- An Azure subscription (free tier works with Standard_B1s VM)
- SSH key pair (`~/.ssh/id_rsa.pub` by default)

## Usage

### 1. Authenticate with Azure

```bash
az login
```

Or set environment variables for CI/CD:
```bash
export ARM_CLIENT_ID="..."
export ARM_CLIENT_SECRET="..."
export ARM_TENANT_ID="..."
export ARM_SUBSCRIPTION_ID="..."
```

### 2. Configure Variables

```bash
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars — set allowed_ssh_cidr to your IP
curl ifconfig.me  # get your IP
```

### 3. Deploy

```bash
terraform init
terraform plan
terraform apply
```

### 4. Connect to VM

```bash
# Get connection command from outputs
terraform output ssh_command
# e.g.: ssh azureuser@20.x.x.x
```

### 5. Clean Up

```bash
terraform destroy
```

> **Important**: Always run `terraform destroy` when done to avoid charges.

## Project Structure

```
azure-iac-lab/
├── providers.tf              # azurerm provider config
├── main.tf                   # Root module — composes all child modules
├── variables.tf              # Input variables
├── outputs.tf                # Public outputs (VM IP, VNet ID, etc.)
├── terraform.tfvars.example  # Template (no secrets)
├── modules/
│   ├── resource_group/       # azurerm_resource_group
│   ├── vnet/                 # VNet + Subnet (≈ VPC + Subnets)
│   ├── nsg/                  # NSG + rules (≈ Security Groups)
│   ├── vm/                   # Azure VM + NIC + Public IP
│   └── keyvault/             # Key Vault + Secret + RBAC
└── docs/
    └── AWS_AZURE_MAPPING.md  # Full AWS→Azure equivalents table
```

## Key Design Patterns

**Managed Identity over credentials** — The VM reads Key Vault secrets using its System-assigned
Managed Identity. No passwords stored in config. Equivalent to AWS EC2 using an IAM Instance Profile
to call SSM GetParameter.

**NSG at subnet level** — NSG is associated with the subnet (not just the NIC), following
Microsoft Well-Architected Framework recommendations for defense in depth.

**Common tags** — All resources tagged with `Project`, `Environment`, `ManagedBy` for
cost management and governance.

## Cost Estimate (East US)

| Resource | Size | Monthly Cost |
|----------|------|-------------|
| Azure VM | Standard_B1s | ~$7.59/mo (or free-tier eligible) |
| Public IP | Static Standard | ~$3.65/mo |
| Key Vault | Standard | ~$0.03/10k ops |
| VNet, NSG, Subnet | — | Free |

**Destroy when not in use** to keep costs near zero.
