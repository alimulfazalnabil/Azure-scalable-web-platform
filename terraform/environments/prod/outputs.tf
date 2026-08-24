output "resource_group_name" {
  description = "The production resource group name."
  value       = module.resource_group.name
}

output "app_service_name" {
  description = "The production Linux Web App name."
  value       = module.app_service.name
}

output "app_service_default_hostname" {
  description = "The default hostname assigned to the Linux Web App."
  value       = module.app_service.default_hostname
}

output "front_door_endpoint_hostname" {
  description = "The Azure Front Door default endpoint hostname."
  value       = module.front_door.endpoint_hostname
}

output "sql_server_fqdn" {
  description = "The Azure SQL logical server FQDN."
  value       = module.azure_sql.fully_qualified_domain_name
}

output "storage_account_name" {
  description = "The production storage account name."
  value       = module.storage.storage_account_name
}
