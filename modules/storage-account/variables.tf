variable "name" {
  description = "Globally unique Storage Account name (3-24 lowercase alphanumeric characters)."
  type        = string
}

variable "location" {
  description = "Azure region for the Storage Account."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Resource Group."
  type        = string
}

variable "account_tier" {
  description = "Storage account tier (Standard or Premium)."
  type        = string
  default     = "Standard"
}

variable "replication_type" {
  description = "Replication strategy (LRS, GRS, RAGRS, ZRS, GZRS)."
  type        = string
  default     = "LRS"
}

variable "containers" {
  description = "Optional list of private blob containers to create."
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Tags applied to the Storage Account."
  type        = map(string)
  default     = {}
}
