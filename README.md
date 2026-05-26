# Azure Infrastructure with Terraform

Modular Terraform project to provision a production-ready Azure environment. Covers networking, compute, storage, database, and secrets management — all structured for multi-environment deployments (dev, staging, prod).

## Architecture

```
azure-infrastructure-terraform/
├── main.tf                  # Root module - wires everything together
├── variables.tf             # Input variables
├── outputs.tf               # Output values
├── .gitignore
├── modules/
│   ├── vnet/                # Virtual Network, Subnets, NSGs, NAT Gateway
│   ├── vm/                  # Linux VM with SSH key stored in Key Vault
│   ├── storage/             # Storage Account with private containers
│   ├── keyvault/            # Key Vault with access policies
│   └── sql/                 # Azure SQL Server + Database
└── environments/
    ├── dev/terraform.tfvars
    ├── staging/terraform.tfvars
    └── prod/terraform.tfvars
```

## What Gets Provisioned

- **Resource Group** — scoped per environment
- **Virtual Network** — with app, db, and mgmt subnets
- **NSGs** — app subnet allows HTTPS inbound only; db subnet allows SQL only from app subnet
- **NAT Gateway** — for outbound internet from private subnets
- **Key Vault** — stores VM SSH keys and SQL passwords; network access locked down
- **Linux VM** — Ubuntu 22.04, SSH key auto-generated and stored in Key Vault
- **Storage Account** — versioning enabled, TLS 1.2 enforced, GRS replication in prod
- **Azure SQL** — Azure AD admin configured, public access blocked, password in Key Vault

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/downloads) >= 1.3.0
- [Azure CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli) installed and logged in
- An Azure subscription with Contributor access
- A storage account for Terraform remote state (update `backend` block in `main.tf`)

## Usage

### 1. Login to Azure
```bash
az login
az account set --subscription "<your-subscription-id>"
```

### 2. Initialize Terraform
```bash
terraform init
```

### 3. Deploy to dev
```bash
terraform plan -var-file="environments/dev/terraform.tfvars"
terraform apply -var-file="environments/dev/terraform.tfvars"
```

### 4. Deploy to prod
```bash
terraform plan -var-file="environments/prod/terraform.tfvars"
terraform apply -var-file="environments/prod/terraform.tfvars"
```

### 5. Destroy environment
```bash
terraform destroy -var-file="environments/dev/terraform.tfvars"
```

## Environment Differences

| Setting            | Dev           | Prod              |
|--------------------|---------------|-------------------|
| VM Size            | Standard_B2s  | Standard_D4s_v3   |
| Storage Replication| LRS           | GRS               |
| SQL SKU            | S0            | S2                |
| VNet Address Space | 10.0.0.0/16   | 10.1.0.0/16       |

## Security Highlights

- SSH private keys never leave Key Vault
- SQL passwords auto-generated and stored in Key Vault
- NSGs follow least-privilege — only required ports open
- Storage accounts deny public access by default
- TLS 1.2 enforced on all services
- VM uses system-assigned managed identity

## Tech Stack

`Terraform` `Azure` `Azure VNet` `Azure Key Vault` `Azure SQL` `Azure Storage` `NSG` `NAT Gateway`
