variable "account_name" {
  description = "The Azure Storage Account name."
  type        = string
}

variable "container_name" {
  description = "The private blob container name."
  type        = string
}

variable "resource_group_name" {
  description = "The resource group name for the storage resources."
  type        = string
}

variable "location" {
  description = "The Azure region for the storage resources."
  type        = string
}

variable "account_tier" {
  description = "The storage account performance tier."
  type        = string
  default     = "Standard"
}

variable "account_replication_type" {
  description = "The storage account replication type."
  type        = string
  default     = "ZRS"
}

variable "public_network_access_enabled" {
  description = "Whether the storage account allows public network access. Prefer false when private endpoints are in place."
  type        = bool
  default     = false
}

variable "tags" {
  description = "Tags applied to storage resources."
  type        = map(string)
  default     = {}
}
