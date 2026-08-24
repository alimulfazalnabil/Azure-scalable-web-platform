output "server_id" {
  description = "The Azure SQL server resource ID."
  value       = azurerm_mssql_server.this.id
}

output "server_name" {
  description = "The Azure SQL server name."
  value       = azurerm_mssql_server.this.name
}

output "fully_qualified_domain_name" {
  description = "The fully qualified domain name of the Azure SQL server."
  value       = azurerm_mssql_server.this.fully_qualified_domain_name
}

output "database_id" {
  description = "The Azure SQL database ID."
  value       = azurerm_mssql_database.this.id
}

output "database_name" {
  description = "The Azure SQL database name."
  value       = azurerm_mssql_database.this.name
}
