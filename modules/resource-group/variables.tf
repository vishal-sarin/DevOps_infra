variable "resource_groups" {
  description = "Map of Azure Resource Groups to create using for_each."
  type = map(object({
    name     = string
    location = string
    tags     = optional(map(string), {})
  }))

  validation {
    condition     = length(var.resource_groups) > 0
    error_message = "resource_groups map must contain at least one Resource Group."
  }
}

variable "common_tags" {
  description = "Common tags merged onto every Resource Group."
  type        = map(string)
  default     = {}
}
