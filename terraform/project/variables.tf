variable "project_name" {
  description = "Project name used for resource naming"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "random_suffix" {
  description = "Short random suffix for globally unique resources"
  type        = string
}

variable "app_service_plan_sku" {
  description = "SKU for the Function hosting plan"
  type        = string
  default     = "B1"
}

variable "apim_publisher_name" {
  description = "APIM publisher name"
  type        = string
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
  description = "Additional app settings for Azure Functions Agent capabilities"
  type        = map(string)
  default     = {}
}

variable "tags" {
  description = "Tags applied to resources"
  type        = map(string)
  default     = {}
}
