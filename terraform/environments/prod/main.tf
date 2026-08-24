provider "azurerm" {
  features {}
}

locals {
  name_prefix = "${var.prefix}-${var.environment}"
  sql_server_name = substr(
    lower("${replace(var.prefix, "-", "")}${replace(var.environment, "-", "")}sql"),
    0,
    63
  )

  common_tags = merge(
    {
      environment = var.environment
      managed_by  = "terraform"
      workload    = var.workload_name
    },
    var.tags
  )
}

module "resource_group" {
  source = "../../modules/resource_group"

  name     = "${local.name_prefix}-rg"
  location = var.location
  tags     = local.common_tags
}

module "storage" {
  source = "../../modules/storage"

  account_name                  = var.storage_account_name
  container_name                = var.storage_container_name
  resource_group_name           = module.resource_group.name
  location                      = module.resource_group.location
  account_replication_type      = "ZRS"
  public_network_access_enabled = false
  tags                          = local.common_tags
}

module "azure_sql" {
  source = "../../modules/azure_sql"

  server_name                   = local.sql_server_name
  database_name                 = "${local.name_prefix}-db"
  resource_group_name           = module.resource_group.name
  location                      = module.resource_group.location
  administrator_login           = var.sql_administrator_login
  administrator_password        = var.sql_administrator_password
  backup_retention_days         = var.sql_backup_retention_days
  allowed_firewall_rules        = var.sql_firewall_rules
  allow_azure_services          = false
  public_network_access_enabled = var.sql_public_network_access_enabled
  tags                          = local.common_tags
}

module "app_service" {
  source = "../../modules/app_service"

  name                = "${local.name_prefix}-app"
  service_plan_name   = "${local.name_prefix}-plan"
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  sku_name            = var.app_service_sku
  app_settings = {
    NODE_ENV               = "production"
    STORAGE_ACCOUNT_NAME   = module.storage.storage_account_name
    STORAGE_CONTAINER_NAME = module.storage.container_name
    SQL_DATABASE_NAME      = module.azure_sql.database_name
    SQL_SERVER_FQDN        = module.azure_sql.fully_qualified_domain_name
  }
  tags = local.common_tags
}

module "front_door" {
  source = "../../modules/front_door"

  resource_group_name = module.resource_group.name
  profile_name        = "${local.name_prefix}-fd-profile"
  endpoint_name       = "${local.name_prefix}-fd-endpoint"
  origin_group_name   = "${local.name_prefix}-fd-origins"
  origin_name         = "${local.name_prefix}-app-origin"
  route_name          = "${local.name_prefix}-route"
  host_name           = module.app_service.default_hostname
  tags                = local.common_tags
}

resource "azurerm_role_assignment" "app_storage_blob_contributor" {
  scope                = module.storage.storage_account_id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = module.app_service.principal_id

  depends_on = [module.app_service]
}
