variable "name" {
  description = "Function App name"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group name"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "service_plan_id" {
  description = "App Service plan resource ID"
  type        = string
}

variable "storage_account_name" {
  description = "Storage account name"
  type        = string
}

variable "storage_account_access_key" {
  description = "Storage account primary access key"
  type        = string
  sensitive   = true
}

variable "dotnet_version" {
  description = "Dotnet runtime version"
  type        = string
  default     = "8.0"
}

variable "worker_runtime" {
  description = "Function runtime"
  type        = string
  default     = "dotnet-isolated"
}

variable "log_analytics_workspace_name" {
  description = "Log Analytics workspace name"
  type        = string
}

variable "application_insights_name" {
  description = "Application Insights name"
  type        = string
}

variable "function_agent_app_settings" {
  description = "Additional app settings for Azure Functions Agent capabilities"
  type        = map(string)
  default     = {}
}

variable "tags" {
  description = "Resource tags"
  type        = map(string)
  default     = {}
}
