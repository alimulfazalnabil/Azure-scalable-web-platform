resource_group_name    = "rg-scalable-web-prod-01"
location               = "eastus"
asp_name               = "asp-web-prod-01"
app_name               = "app-business-web-prod-01"
app_service_sku        = "P1v3"
sql_server_name        = "sql-server-prod-01"
sql_db_name            = "sqldb-enterprise-01"
sql_admin_username     = "sqladminuser"
sql_admin_password     = "P@ssw0rdSecure2026!"
storage_account_name   = "stwebassetsprod01"
storage_container_name = "uploads"
fd_profile_name        = "fd-profile-prod-01"
fd_endpoint_name       = "fde-business-app-01"

tags = {
  Environment = "Production"
  Project     = "Scalable-Web-Platform"
  ManagedBy   = "Terraform"
}
