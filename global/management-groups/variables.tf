variable "root_management_group_name" {
  description = "Short unique ID for the organization root landing-zone management group."
  type        = string
  default     = "org-root"
}

variable "root_display_name" {
  description = "Display name for the root management group."
  type        = string
  default     = "Organization Root"
}

variable "child_management_groups" {
  description = "Map of child management group IDs to display names."
  type        = map(string)
  default = {
    org-platform = "Platform"
    org-dev      = "Development"
    org-uat      = "UAT"
    org-prod     = "Production"
  }
}
