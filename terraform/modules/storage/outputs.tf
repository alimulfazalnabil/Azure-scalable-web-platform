output "storage_account_id" {
  description = "The storage account resource ID."
  value       = azurerm_storage_account.this.id
}

output "storage_account_name" {
  description = "The storage account name."
  value       = azurerm_storage_account.this.name
}

output "primary_blob_endpoint" {
  description = "The primary blob endpoint."
  value       = azurerm_storage_account.this.primary_blob_endpoint
}

output "container_id" {
  description = "The blob container resource ID."
  value       = azurerm_storage_container.this.id
}

output "container_name" {
  description = "The blob container name."
  value       = azurerm_storage_container.this.name
}
