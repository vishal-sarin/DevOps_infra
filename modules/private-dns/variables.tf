variable "zone_name" {
  description = "Private DNS zone domain name (e.g., dev.myapp.internal)."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Resource Group."
  type        = string
}

variable "vnet_id" {
  description = "Virtual Network ID to link to the Private DNS zone."
  type        = string
}

variable "vnet_link_name" {
  description = "Name of the Private DNS Virtual Network link."
  type        = string
}

variable "registration_enabled" {
  description = "Whether auto-registration of VM hostnames in the VNet is enabled."
  type        = bool
  default     = true
}

variable "a_records" {
  description = "Optional map of A records (record name => list of IPv4 addresses)."
  type        = map(list(string))
  default     = {}
}

variable "tags" {
  description = "Tags applied to Private DNS resources."
  type        = map(string)
  default     = {}
}
