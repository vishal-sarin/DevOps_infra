variable "target_management_group_id" {
  description = "Management Group ID where governance policies are assigned."
  type        = string
}

variable "allowed_locations" {
  description = "Allowed Azure regions enforced by Azure Policy."
  type        = list(string)
  default     = ["eastus", "centralindia"]
}

variable "required_tag_names" {
  description = "List of mandatory tag keys enforced on Resource Groups."
  type        = list(string)
  default     = ["Environment", "ManagedBy"]
}
