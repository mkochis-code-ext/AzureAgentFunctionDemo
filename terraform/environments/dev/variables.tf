variable "project_name" {
  description = "Project name used for naming resources"
  type        = string
  default     = "agentdemo"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "eastus"
}

variable "app_service_plan_sku" {
  description = "SKU for the Function hosting plan"
  type        = string
  default     = "B1"
}

variable "apim_publisher_name" {
  description = "APIM publisher name"
  type        = string
  default     = "Azure Function Agent Demo"
}

variable "apim_publisher_email" {
  description = "APIM publisher email"
  type        = string
}

variable "apim_sku_name" {
  description = "APIM SKU"
  type        = string
  default     = "Consumption_0"
}

variable "function_agent_app_settings" {
  description = "Additional Azure Functions Agent runtime settings"
  type        = map(string)
  default     = {}
}

variable "tags" {
  description = "Additional tags"
  type        = map(string)
  default = {
    demo = "azure-function-agent"
  }
}
