output "app_service_url" {
  value = "https://${module.app_service.default_hostname}"
}

output "front_door_url" {
  value = "https://${module.front_door.frontdoor_endpoint_hostname}"
}

output "sql_server_fqdn" {
  value = module.azure_sql.server_fqdn
}
