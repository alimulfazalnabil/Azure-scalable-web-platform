output "profile_id" {
  description = "The Front Door profile resource ID."
  value       = azurerm_cdn_frontdoor_profile.this.id
}

output "endpoint_hostname" {
  description = "The default hostname exposed by Azure Front Door."
  value       = azurerm_cdn_frontdoor_endpoint.this.host_name
}

output "route_id" {
  description = "The Front Door route resource ID."
  value       = azurerm_cdn_frontdoor_route.this.id
}
