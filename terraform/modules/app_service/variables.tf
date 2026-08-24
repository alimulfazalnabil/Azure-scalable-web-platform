variable "asp_name" {
  type = string
}

variable "app_name" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "sku_name" {
  type    = string
  default = "P1v3"
}

variable "tags" {
  type    = map(string)
  default = {}
}
