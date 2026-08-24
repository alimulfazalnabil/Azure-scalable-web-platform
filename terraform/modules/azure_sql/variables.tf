variable "server_name" {
  description = "The Azure SQL logical server name."
  type        = string
}

variable "database_name" {
  description = "The Azure SQL database name."
  type        = string
}

variable "resource_group_name" {
  description = "The resource group name for the SQL resources."
  type        = string
}

variable "location" {
  description = "The Azure region for the SQL resources."
  type        = string
}

variable "administrator_login" {
  description = "Administrator login name for the SQL server."
  type        = string
}

variable "administrator_password" {
  description = "Administrator password for the SQL server."
  type        = string
  sensitive   = true
}

variable "database_sku_name" {
  description = "SKU name for the SQL database."
  type        = string
  default     = "S0"
}

variable "collation" {
  description = "The SQL database collation."
  type        = string
  default     = "SQL_Latin1_General_CP1_CI_AS"
}

variable "allowed_firewall_rules" {
  description = "Map of SQL firewall rules keyed by rule name."
  type = map(object({
    start_ip_address = string
    end_ip_address   = string
  }))
  default = {}
}

variable "allow_azure_services" {
  description = "Whether to allow trusted Azure services to access the SQL server."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Tags applied to SQL resources."
  type        = map(string)
  default     = {}
}
