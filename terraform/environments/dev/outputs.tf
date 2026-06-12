output "resource_group_name" {
  value = module.project.resource_group_name
}

output "function_app_name" {
  value = module.project.function_app_name
}

output "function_app_default_hostname" {
  value = module.project.function_app_default_hostname
}

output "api_management_gateway_url" {
  value = module.project.api_management_gateway_url
}

output "agent_api_url" {
  value = module.project.agent_api_path
}
