variable "name_prefix" {
  description = "Naming prefix for networking resources (e.g., myapp-dev)."
  type        = string
}

variable "location" {
  description = "Azure region for networking resources."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Resource Group."
  type        = string
}

variable "vnet_cidr" {
  description = "CIDR block for the Virtual Network."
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
  description = "Source CIDRs allowed inbound HTTP/HTTPS access to the frontend tier."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "allowed_ssh_cidrs" {
  description = "Trusted source CIDRs allowed SSH access to the frontend tier."
  type        = list(string)
  default     = []
}

variable "backend_port" {
  description = "Listening port for backend application traffic from frontend."
  type        = number
  default     = 8080
}

variable "database_port" {
  description = "Listening port for database traffic from backend."
  type        = number
  default     = 5432
}

variable "tags" {
  description = "Common tags applied to networking resources."
  type        = map(string)
  default     = {}
}
