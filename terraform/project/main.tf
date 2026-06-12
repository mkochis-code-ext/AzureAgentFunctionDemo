locals {
  tags = merge(var.tags, {
    environment = var.environment
    project     = var.project_name
  })

  resource_group_name  = "${var.project_name}-${var.environment}-rg-${var.random_suffix}"
  storage_account_name = substr(replace("${var.project_name}${var.environment}stg${var.random_suffix}", "-", ""), 0, 24)
  service_plan_name    = "${var.project_name}-${var.environment}-plan-${var.random_suffix}"
  function_app_name    = "${var.project_name}-${var.environment}-func-${var.random_suffix}"
  app_insights_name    = "${var.project_name}-${var.environment}-appi-${var.random_suffix}"
  log_analytics_name   = "${var.project_name}-${var.environment}-law-${var.random_suffix}"
  api_management_name  = "${var.project_name}-${var.environment}-apim-${var.random_suffix}"
}

module "resource_group" {
  source   = "../modules/azurerm/resource_group"
  name     = local.resource_group_name
  location = var.location
  tags     = local.tags
}

module "storage_account" {
  source              = "../modules/azurerm/storage_account"
  name                = local.storage_account_name
  resource_group_name = module.resource_group.name
  location            = var.location
  tags                = local.tags
}

module "service_plan" {
  source              = "../modules/azurerm/service_plan"
  name                = local.service_plan_name
  resource_group_name = module.resource_group.name
  location            = var.location
  sku_name            = var.app_service_plan_sku
  tags                = local.tags
}

module "function_app" {
  source                       = "../modules/azurerm/function_app"
  name                         = local.function_app_name
  resource_group_name          = module.resource_group.name
  location                     = var.location
  service_plan_id              = module.service_plan.id
  storage_account_name         = module.storage_account.name
  storage_account_access_key   = module.storage_account.primary_access_key
  log_analytics_workspace_name = local.log_analytics_name
  application_insights_name    = local.app_insights_name
  function_agent_app_settings  = var.function_agent_app_settings
  tags                         = local.tags
}

module "api_management" {
  source                = "../modules/azurerm/api_management"
  name                  = local.api_management_name
  location              = var.location
  resource_group_name   = module.resource_group.name
  publisher_name        = var.apim_publisher_name
  publisher_email       = var.apim_publisher_email
  sku_name              = var.apim_sku_name
  function_app_hostname = module.function_app.default_hostname
}
