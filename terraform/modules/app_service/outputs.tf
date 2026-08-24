output "id" {
  description = "The Linux Web App resource ID."
  value       = azurerm_linux_web_app.this.id
}

output "name" {
  description = "The Linux Web App name."
  value       = azurerm_linux_web_app.this.name
}

output "default_hostname" {
  description = "The default hostname assigned to the Linux Web App."
  value       = azurerm_linux_web_app.this.default_hostname
}

output "principal_id" {
  description = "The system-assigned managed identity principal ID."
  value       = azurerm_linux_web_app.this.identity[0].principal_id
}

output "service_plan_id" {
  description = "The App Service plan ID."
  value       = azurerm_service_plan.this.id
}
