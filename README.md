# Azure Infra Daily Practice

A Terraform practice repository for provisioning modular Azure infrastructure across multiple environments (`dev`, `QA`, and `prod`).

## Repository Structure

```text
.
├── enviornment/
│   ├── dev/          # Development environment configuration
│   ├── QA/           # QA environment configuration
│   └── prod/         # Production environment configuration
└── modules/
    ├── azurerm_resource_group/
    ├── azurerm_virtual_network/
    ├── azurerm_subnet/
    ├── azurerm_public_ip/
    ├── azurerm_network_security_group/
    └── azurerm_virtual_machine/
```

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/downloads) `>= 1.3.0`
- `hashicorp/azurerm` provider `~> 3.0`
- [Azure CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli) authenticated to your Azure subscription (`az login`)

## Getting Started

1. Navigate to an environment directory (for example, `enviornment/dev`):

   ```bash
   cd enviornment/dev
   ```

2. Update the placeholder values before running Terraform:
   - In `provider.tf`: replace `REPLACE_WITH_EXISTING_STORAGE_ACCOUNT` and `REPLACE_WITH_EXISTING_CONTAINER` (and `resource_group_name` if needed) for the `azurerm` backend.
   - In `terraform.tfvars`: replace `REPLACE_WITH_YOUR_SSH_PUBLIC_KEY` and adjust resource names, locations, or `ssh_source_address_prefix` as needed.

3. Initialize, plan, and apply:

   ```bash
   terraform init
   terraform plan
   terraform apply
   ```
