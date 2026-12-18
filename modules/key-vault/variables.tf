variable "name" {
  description = "Globally unique Key Vault name (3-24 alphanumeric or hyphen characters)."
  type        = string
}

variable "location" {
  description = "Azure region for the Key Vault."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Resource Group."
  type        = string
}

variable "sku_name" {
  description = "Key Vault SKU (standard or premium)."
  type        = string
  default     = "standard"
}

variable "purge_protection_enabled" {
  description = "Enable purge protection (recommended true for production)."
  type        = bool
  default     = false
}

variable "soft_delete_retention_days" {
  description = "Number of days to retain soft-deleted secrets/keys (7-90)."
  type        = number
  default     = 30
}

variable "allowed_subnet_ids" {
  description = "Optional list of subnet IDs allowed through Key Vault network ACLs."
  type        = list(string)
  default     = []
}

variable "principal_id" {
  description = "Object ID of the identity receiving Key Vault Secrets Officer"
  type        = string
}

variable "allowed_ip_rules" {
  description = "Optional list of public IPv4 addresses or CIDRs allowed through Key Vault network ACLs."
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Tags applied to the Key Vault."
  type        = map(string)
  default     = {}
}
