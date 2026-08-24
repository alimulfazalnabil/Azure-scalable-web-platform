module "rg" {
  source              = "../../modules/resource_group"
  resource_group_name = var.resource_group_name
  location            = var.location
  tags                = var.tags
}

module "app_service" {
  source              = "../../modules/app_service"
  asp_name            = var.asp_name
  app_name            = var.app_name
  resource_group_name = module.rg.name
  location            = module.rg.location
  sku_name            = var.app_service_sku
  tags                = var.tags
}

module "azure_sql" {
  source              = "../../modules/azure_sql"
  server_name         = var.sql_server_name
  db_name             = var.sql_db_name
  resource_group_name = module.rg.name
  location            = module.rg.location
  admin_username      = var.sql_admin_username
  admin_password      = var.sql_admin_password
  tags                = var.tags
}

module "storage" {
  source               = "../../modules/storage"
  storage_account_name = var.storage_account_name
  container_name       = var.storage_container_name
  resource_group_name  = module.rg.name
  location             = module.rg.location
  tags                 = var.tags
}

module "front_door" {
  source               = "../../modules/front_door"
  profile_name         = var.fd_profile_name
  endpoint_name        = var.fd_endpoint_name
  resource_group_name  = module.rg.name
  app_service_hostname = module.app_service.default_hostname
  tags                 = var.tags
}
