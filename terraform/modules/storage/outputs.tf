output "storage_account_name" {
  value = azurerm_storage_account.st.name
}

output "primary_connection_string" {
  value     = azurerm_storage_account.st.primary_connection_string
  sensitive = true
}
