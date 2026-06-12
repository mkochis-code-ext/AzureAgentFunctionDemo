variable "name" {
  description = "APIM name"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group name"
  type        = string
}

variable "publisher_name" {
  description = "APIM publisher name"
  type        = string
}

variable "publisher_email" {
  description = "APIM publisher email"
  type        = string
}

variable "sku_name" {
  description = "APIM SKU"
  type        = string
  default     = "Consumption_0"
}

variable "function_app_hostname" {
  description = "Function App hostname to front with APIM"
  type        = string
}
