variable "location" {
  description = "Azure region for Network Security Groups."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Resource Group."
  type        = string
}

variable "nsgs" {
  description = "Map of Network Security Groups, their target subnet IDs, and security rules."
  type = map(object({
    name      = string
    subnet_id = string
    rules = map(object({
      priority                   = number
      direction                  = string
      access                     = string
      protocol                   = string
      source_port_range          = optional(string, "*")
      destination_port_range     = optional(string, null)
      destination_port_ranges    = optional(list(string), null)
      source_address_prefix      = optional(string, null)
      source_address_prefixes    = optional(list(string), null)
      destination_address_prefix = optional(string, "*")
    }))
  }))
}

variable "tags" {
  description = "Common tags applied to NSGs."
  type        = map(string)
  default     = {}
}
