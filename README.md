# AzureAgentFunctionDemo

A repo demonstrating how to deploy an Azure Function into a resource group, stage it behind Azure API Management, and wire in the new Azure Functions Agent runtime settings.

## Repository structure

- `terraform/` — modular Terraform scaffold for the deployment example
- `terraform/environments/dev/` — environment-specific inputs and outputs
- `terraform/project/` — project-level orchestration
- `terraform/modules/azurerm/` — reusable Azure resource modules

## Getting started

1. Review `terraform/README.md` for the architecture overview.
2. Copy `terraform/environments/dev/terraform.tfvars.example` to `terraform/environments/dev/terraform.tfvars` and fill in your values.
3. Run `terraform init` and `terraform apply` from `terraform/environments/dev`.
