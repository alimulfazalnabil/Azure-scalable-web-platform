variable "name" {
  description = "The Linux Web App name."
  type        = string
}

variable "resource_group_name" {
  description = "The resource group name for the App Service resources."
  type        = string
}

variable "location" {
  description = "The Azure region for the App Service resources."
  type        = string
}

variable "service_plan_name" {
  description = "The App Service plan name."
  type        = string
}

variable "sku_name" {
  description = "The App Service plan SKU."
  type        = string
  default     = "P1v3"
}

variable "health_check_path" {
  description = "Path used by Azure App Service health checks."
  type        = string
  default     = "/health"
}

variable "node_version" {
  description = "Node.js runtime version for the Linux Web App."
  type        = string
  default     = "20-lts"
}

variable "app_command_line" {
  description = "Startup command executed by Azure App Service."
  type        = string
  default     = "node dist/server.js"
}

variable "app_settings" {
  description = "Application settings assigned to the web app."
  type        = map(string)
  default     = {}
}

variable "tags" {
  description = "Tags applied to App Service resources."
  type        = map(string)
  default     = {}
}
