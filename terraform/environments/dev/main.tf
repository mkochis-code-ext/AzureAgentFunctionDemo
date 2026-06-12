terraform {
  required_version = ">= 1.0.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }

    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "random_string" "suffix" {
  length  = 6
  upper   = false
  lower   = true
  numeric = true
  special = false
}

module "project" {
  source                      = "../../project"
  project_name                = var.project_name
  environment                 = var.environment
  location                    = var.location
  random_suffix               = random_string.suffix.result
  app_service_plan_sku        = var.app_service_plan_sku
  apim_publisher_name         = var.apim_publisher_name
  apim_publisher_email        = var.apim_publisher_email
  apim_sku_name               = var.apim_sku_name
  function_agent_app_settings = var.function_agent_app_settings
  tags                        = var.tags
}
