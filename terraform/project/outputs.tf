output "resource_group_name" {
  value = module.resource_group.name
}

output "function_app_name" {
  value = module.function_app.name
}

output "function_app_default_hostname" {
  value = module.function_app.default_hostname
}

output "api_management_gateway_url" {
  value = module.api_management.gateway_url
}

output "agent_api_path" {
  value = "https://${module.api_management.gateway_url}/agent"
}
