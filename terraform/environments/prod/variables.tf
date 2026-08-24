variable "location" {
  description = "Primary Azure region for all platform resources."
  type        = string
}

variable "prefix" {
  description = "Naming prefix used for all resources."
  type        = string
}

variable "environment" {
  description = "Environment name appended to Azure resources."
  type        = string
  default     = "prod"
}

variable "workload_name" {
  description = "Logical workload name applied in resource tags."
  type        = string
  default     = "business-web-platform"
}

variable "sql_administrator_login" {
  description = "Administrator login for the Azure SQL logical server."
  type        = string
  sensitive   = true
}

variable "sql_administrator_password" {
  description = "Administrator password for the Azure SQL logical server."
  type        = string
  sensitive   = true
}

variable "sql_firewall_rules" {
  description = "Optional SQL firewall rules keyed by rule name."
  type = map(object({
    start_ip_address = string
    end_ip_address   = string
  }))
  default = {}
}

variable "sql_public_network_access_enabled" {
  description = "Whether Azure SQL uses public network access. Set to false when private endpoints or VNet integration are used."
  type        = bool
  default     = false
}

variable "sql_backup_retention_days" {
  description = "Short-term Azure SQL backup retention in days."
  type        = number
  default     = 7
}

variable "app_service_sku" {
  description = "SKU used for the Linux App Service plan."
  type        = string
  default     = "P1v3"
}

variable "storage_account_name" {
  description = "Globally unique Azure Storage Account name."
  type        = string
}

variable "storage_container_name" {
  description = "Private blob container name used by the application."
  type        = string
  default     = "appdata"
}

variable "tags" {
  description = "Additional tags applied to every resource."
  type        = map(string)
  default     = {}
}
