location                          = "eastus2"
prefix                            = "azweb"
environment                       = "prod"
storage_account_name              = "azwebprodsa001"
storage_container_name            = "appdata"
app_service_sku                   = "P1v3"
sql_public_network_access_enabled = false

tags = {
  cost_center = "platform"
  owner       = "cloud-team"
}
