resource "azurerm_service_plan" "this" {
  name                = var.service_plan_name
  location            = var.location
  resource_group_name = var.resource_group_name
  os_type             = "Linux"
  sku_name            = var.sku_name
  tags                = var.tags
}

resource "azurerm_linux_web_app" "this" {
  name                = var.name
  location            = var.location
  resource_group_name = var.resource_group_name
  service_plan_id     = azurerm_service_plan.this.id
  https_only          = true
  tags                = var.tags

  identity {
    type = "SystemAssigned"
  }

  site_config {
    always_on               = true
    app_command_line        = var.app_command_line
    ftps_state              = "Disabled"
    health_check_path       = var.health_check_path
    http2_enabled           = true
    minimum_tls_version     = "1.2"
    scm_minimum_tls_version = "1.2"

    application_stack {
      node_version = var.node_version
    }
  }

  app_settings = merge(
    {
      WEBSITE_RUN_FROM_PACKAGE            = "1"
      WEBSITE_HEALTHCHECK_MAXPINGFAILURES = "10"
      WEBSITES_PORT                       = "8080"
    },
    var.app_settings
  )
}
