variable "name" {
  description = "App Service plan name"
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

variable "sku_name" {
  description = "SKU for the app service plan"
  type        = string
  default     = "B1"
}

variable "tags" {
  description = "Resource tags"
  type        = map(string)
  default     = {}
}
