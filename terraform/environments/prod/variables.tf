variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "asp_name" {
  type = string
}

variable "app_name" {
  type = string
}

variable "app_service_sku" {
  type = string
}

variable "sql_server_name" {
  type = string
}

variable "sql_db_name" {
  type = string
}

variable "sql_admin_username" {
  type = string
}

variable "sql_admin_password" {
  type      = string
  sensitive = true
}

variable "storage_account_name" {
  type = string
}

variable "storage_container_name" {
  type = string
}

variable "fd_profile_name" {
  type = string
}

variable "fd_endpoint_name" {
  type = string
}

variable "tags" {
  type    = map(string)
  default = {}
}
