variable "name" {
  description = "Name of the Virtual Network."
  type        = string
}

variable "location" {
  description = "Azure region for the Virtual Network."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Resource Group."
  type        = string
}

variable "address_space" {
  description = "Address space CIDR list for the Virtual Network."
  type        = list(string)

  validation {
    condition     = length(var.address_space) > 0 && alltrue([for c in var.address_space : can(cidrhost(c, 0))])
    error_message = "address_space must contain at least one valid IPv4 CIDR block."
  }
}

variable "dns_servers" {
  description = "Optional custom DNS server IPs for the Virtual Network."
  type        = list(string)
  default     = []
}

variable "subnets" {
  description = "Map of subnet configurations keyed by logical name."
  type = map(object({
    name              = string
    address_prefixes  = list(string)
    service_endpoints = optional(list(string), [])
  }))
}

variable "tags" {
  description = "Tags applied to the Virtual Network."
  type        = map(string)
  default     = {}
}
