variable "name" {
  description = "Name of the Azure Firewall."
  type        = string
}

variable "location" {
  description = "Azure region for the Azure Firewall."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Resource Group."
  type        = string
}

variable "subnet_id" {
  description = "ID of the AzureFirewallSubnet."
  type        = string
}

variable "sku_tier" {
  description = "Azure Firewall SKU tier (Basic, Standard, Premium)."
  type        = string
  default     = "Standard"

  validation {
    condition     = contains(["Basic", "Standard", "Premium"], var.sku_tier)
    error_message = "sku_tier must be Basic, Standard, or Premium."
  }
}

variable "tags" {
  description = "Tags applied to Azure Firewall resources."
  type        = map(string)
  default     = {}
}
