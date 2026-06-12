# Azure Function Agent Demo

This repository now includes a Terraform scaffold for demonstrating an Azure Function deployed into a resource group and exposed through Azure API Management (APIM).

## Layout

terraform/
├── environments/
│   └── dev/
│       ├── main.tf
│       ├── variables.tf
│       ├── outputs.tf
│       └── terraform.tfvars.example
├── project/
│   ├── main.tf
│   ├── variables.tf
│   └── outputs.tf
└── modules/
    └── azurerm/
        ├── resource_group/
        ├── storage_account/
        ├── service_plan/
        ├── function_app/
        └── api_management/

## What this gives you

- Resource group for the demo deployment
- Storage account + Linux App Service plan for the Function App
- Linux Function App with a dedicated `function_agent_app_settings` input for the new Azure Function Agent runtime flags
- APIM instance and a simple API surface that fronts the Function App

## Deployment flow

1. Review and copy `terraform/environments/dev/terraform.tfvars.example` to `terraform.tfvars`.
2. Update the values for your subscription, location, and naming.
3. Run the Terraform workflow from `terraform/environments/dev`.
4. Use the outputs to confirm the Function App hostname and APIM gateway URL.

> Note: the Function App module exposes the agent runtime settings as variables so you can plug in the exact feature flags required by your current Azure Functions Agent runtime build without changing the folder structure.
