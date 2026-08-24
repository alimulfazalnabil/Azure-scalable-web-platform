location                   = "eastus2"
prefix                     = "azweb"
environment                = "prod"
storage_account_name       = "azwebprodsa001"
storage_container_name     = "appdata"
app_service_sku            = "P1v3"
sql_administrator_login    = "sqladminuser"
sql_administrator_password = "ChangeMe-Immediately-123!"

tags = {
  cost_center = "platform"
  owner       = "cloud-team"
}

sql_firewall_rules = {
  office = {
    start_ip_address = "203.0.113.10"
    end_ip_address   = "203.0.113.10"
  }
}
