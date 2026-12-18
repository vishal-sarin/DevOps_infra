# Azure Multi-Environment Terraform Infrastructure

Modular, enterprise-structured Terraform repository for deploying **Dev**, **UAT**, and **Prod** environments on Microsoft Azure with **Frontend**, **Backend**, and **Database** Linux Virtual Machines, supporting landing-zone governance and CI/CD pipelines (both Azure DevOps & GitHub Actions).

## Repository Structure

```text
terraform-azure-infrastructure/
├── modules/                         # Reusable child modules
│   ├── resource-group/              # Azure Resource Group
│   ├── networking/                  # Composite VNet + 3-tier NSG orchestration
│   ├── virtual-network/             # Virtual Network & Subnets
│   ├── nsg/                         # Network Security Groups, rules & subnet associations
│   ├── azure-firewall/              # Azure Firewall & Firewall Policy
│   ├── key-vault/                   # Azure Key Vault (RBAC + network ACLs)
│   ├── storage-account/             # Storage Account (TLS 1.2 + private containers)
│   ├── virtual-machine/             # Linux VM, NIC, optional Static Public IP & data disk
│   ├── private-dns/                 # Private DNS Zone, VNet link & A records
│   └── log-analytics/               # Log Analytics Workspace
├── environments/                    # Isolated environment root modules
│   ├── dev/                         # Development (10.10.0.0/16)
│   ├── uat/                         # UAT (10.20.0.0/16)
│   └── prod/                        # Production (10.30.0.0/16, Zones + Firewall)
├── global/                          # Tenant/Landing-Zone governance
│   ├── management-groups/           # Management group hierarchy
│   ├── policies/                    # Allowed locations & mandatory tags policy assignments
│   └── subscriptions/               # Subscription-to-management-group associations
├── pipelines/                       # Azure DevOps Pipelines YAML
│   ├── terraform-plan.yml
│   └── terraform-apply.yml
├── .github/workflows/               # GitHub Actions Workflows YAML
│   ├── terraform-plan.yml
│   └── terraform-apply.yml
├── .gitignore
└── README.md
```

## Architecture Highlights

- **3-Tier Segmentation (`frontend`, `backend`, `database`)**:
  - **Frontend**: Static Public IP, HTTP/HTTPS (`80`, `443`) inbound, optional SSH from `allowed_ssh_cidrs`.
  - **Backend**: No Public IP; allows `backend_port` (`8080`) & SSH (`22`) **only** from Frontend subnet.
  - **Database**: No Public IP; allows `database_port` (`5432`) & SSH (`22`) **only** from Backend subnet (blocks Frontend) and attaches an extra managed data disk.
- **Enterprise Foundation**: Key Vault (`rbac_authorization_enabled`), Storage Account (`TLS1_2`, private containers), Log Analytics Workspace, Private DNS auto-registering tier A records (`frontend.<env>.myapp.internal`, `backend.<env>.myapp.internal`, `database.<env>.myapp.internal`), and optional Azure Firewall (enabled in `prod`).
- **Environment Isolation**: Separate state files, Resource Groups, non-overlapping VNet CIDRs, and environment-tuned SKUs (`Standard_B*` in Dev, `Standard_B2s/D2s_v5` in UAT, `Standard_D*/E*` + `Premium_LRS` + Availability Zones in Prod).

## Quick Start

1. Authenticate with Azure CLI:
   ```powershell
   az login
   az account set --subscription "<SUBSCRIPTION_ID>"
   ```
2. Deploy an environment (e.g., `dev`):
   ```powershell
   cd environments/dev
   Copy-Item secrets.auto.tfvars.example secrets.auto.tfvars
   # Edit secrets.auto.tfvars with your VM admin password and allowed_ssh_cidrs

   terraform init
   terraform plan
   terraform apply
   ```
3. Configure remote state in `environments/<env>/backend.tf` before team or CI/CD use.


# Make script executable
chmod +x create-azure-backend.sh

# Execute
./create-azure-backend.sh