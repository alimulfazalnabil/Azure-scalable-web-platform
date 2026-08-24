variable "resource_group_name" {
  description = "The resource group name for Front Door resources."
  type        = string
}

variable "profile_name" {
  description = "The Azure Front Door profile name."
  type        = string
}

variable "endpoint_name" {
  description = "The Azure Front Door endpoint name."
  type        = string
}

variable "origin_group_name" {
  description = "The origin group name."
  type        = string
}

variable "origin_name" {
  description = "The origin name."
  type        = string
}

variable "route_name" {
  description = "The Front Door route name."
  type        = string
}

variable "host_name" {
  description = "The App Service default hostname used as the origin host."
  type        = string
}

variable "origin_host_header" {
  description = "Optional host header forwarded to the origin."
  type        = string
  default     = null
}

variable "patterns_to_match" {
  description = "List of route path patterns handled by Front Door."
  type        = list(string)
  default     = ["/*"]
}

variable "tags" {
  description = "Tags applied to Front Door resources."
  type        = map(string)
  default     = {}
}
