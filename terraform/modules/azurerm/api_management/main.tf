resource "azurerm_api_management" "this" {
  name                = var.name
  location            = var.location
  resource_group_name = var.resource_group_name
  publisher_name      = var.publisher_name
  publisher_email     = var.publisher_email

  sku_name = var.sku_name
}

resource "azurerm_api_management_backend" "function" {
  name                = "agent-backend"
  resource_group_name = var.resource_group_name
  api_management_name = azurerm_api_management.this.name
  protocol            = "http"
  url                 = "https://${var.function_app_hostname}"
}

resource "azurerm_api_management_api" "agent" {
  name                = "agent-api"
  resource_group_name = var.resource_group_name
  api_management_name = azurerm_api_management.this.name
  revision            = "1"
  display_name        = "Function Agent Demo API"
  path                = "agent"
  protocols           = ["https"]
  service_url         = "https://${var.function_app_hostname}"
}

resource "azurerm_api_management_api_policy" "agent" {
  api_name            = azurerm_api_management_api.agent.name
  api_management_name = azurerm_api_management.this.name
  resource_group_name = var.resource_group_name

  xml_content = <<XML
<policies>
  <inbound>
    <base />
    <set-backend-service backend-id="${azurerm_api_management_backend.function.name}" />
    <rewrite-uri template="/(.*)" />
  </inbound>
  <backend>
    <base />
  </backend>
  <outbound>
    <base />
  </outbound>
  <on-error>
    <base />
  </on-error>
</policies>
XML
}
