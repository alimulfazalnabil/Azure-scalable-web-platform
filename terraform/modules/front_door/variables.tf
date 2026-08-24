variable "profile_name" {
  type = string
}

variable "endpoint_name" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "app_service_hostname" {
  type = string
}

variable "tags" {
  type    = map(string)
  default = {}
}
