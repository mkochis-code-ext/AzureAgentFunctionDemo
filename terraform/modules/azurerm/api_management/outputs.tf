output "id" {
  value = azurerm_api_management.this.id
}

output "gateway_url" {
  value = "https://${azurerm_api_management.this.gateway_url}"
}

output "api_id" {
  value = azurerm_api_management_api.agent.id
}
