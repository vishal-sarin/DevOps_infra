variable "project_name" {
  description = "Short project identifier used in resource naming."
  type        = string
  default     = "myapp"
}

variable "environment" {
  description = "Environment name (dev, uat, prod)."
  type        = string

  validation {
    condition     = contains(["dev", "uat", "prod"], var.environment)
    error_message = "environment must be one of dev, uat, or prod."
  }
}

variable "unique_suffix" {
  description = "Short alphanumeric suffix for globally unique resources (Key Vault, Storage Account)."
  type        = string
  default     = "001"
}

variable "location" {
  description = "Default Azure region for this environment."
  type        = string
}

variable "resource_groups" {
  description = "Map of Resource Groups to create (keyed by logical tier/purpose: network, compute, shared)."
  type = map(object({
    name_suffix = optional(string)
    location    = optional(string)
    tags        = optional(map(string), {})
  }))

  validation {
    condition     = contains(keys(var.resource_groups), "network") && contains(keys(var.resource_groups), "compute") && contains(keys(var.resource_groups), "shared")
    error_message = "resource_groups must define at least network, compute, and shared keys."
  }
}

variable "vnet_cidr" {
  description = "CIDR block for the environment Virtual Network."
  type        = string
}

variable "subnet_cidrs" {
  description = "Subnet CIDR blocks for frontend, backend, database, and optional AzureFirewallSubnet."
  type = object({
    frontend = string
    backend  = string
    database = string
    firewall = optional(string, null)
  })
}

variable "allowed_web_cidrs" {
  description = "Source CIDRs allowed inbound HTTP/HTTPS to frontend."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "allowed_ssh_cidrs" {
  description = "Trusted source CIDRs allowed SSH access to frontend."
  type        = list(string)
  default     = []
}

variable "backend_port" {
  description = "Backend listening port."
  type        = number
  default     = 8080
}

variable "database_port" {
  description = "Database listening port."
  type        = number
  default     = 5432
}

variable "admin_username" {
  description = "Admin username on Linux VMs."
  type        = string
  default     = "azureuser"
}



variable "vms" {
  description = "Map of VM tiers (frontend, backend, database) and sizing."
  type = map(object({
    vm_size           = string
    create_public_ip  = optional(bool, false)
    os_disk_type      = optional(string, "StandardSSD_LRS")
    os_disk_size_gb   = optional(number, 30)
    data_disk_size_gb = optional(number, 0)
    data_disk_type    = optional(string, "StandardSSD_LRS")
    zone              = optional(string, null)
  }))

  validation {
    condition     = alltrue([for k in keys(var.vms) : contains(["frontend", "backend", "database"], k)])
    error_message = "VM keys must be a subset of: frontend, backend, database."
  }
}

variable "enable_azure_firewall" {
  description = "Whether to deploy Azure Firewall in AzureFirewallSubnet."
  type        = bool
  default     = false
}

variable "key_vault_purge_protection" {
  description = "Enable Key Vault purge protection."
  type        = bool
  default     = false
}

variable "storage_replication_type" {
  description = "Storage account replication type."
  type        = string
  default     = "LRS"
}

variable "log_retention_days" {
  description = "Log Analytics workspace retention in days."
  type        = number
  default     = 30
}

variable "extra_tags" {
  description = "Additional tags applied to all resources."
  type        = map(string)
  default     = {}
}
