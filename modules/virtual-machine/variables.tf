variable "name" {
  description = "Base name for the VM and its NIC, Public IP, and disks."
  type        = string
}

variable "location" {
  description = "Azure region for the VM."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Resource Group."
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID for the VM's network interface."
  type        = string
}

variable "vm_size" {
  description = "Azure VM size SKU (e.g., Standard_B2s, Standard_D2s_v5)."
  type        = string
}

variable "admin_username" {
  description = "Admin username for VM access."
  type        = string
  default     = "azureuser"
}

variable "admin_password" {
  description = "Admin password for VM login."
  type        = string
  sensitive   = true

  validation {
    condition = (
      length(var.admin_password) >= 12 &&
      length(var.admin_password) <= 72 &&
      length([for pattern in ["[a-z]", "[A-Z]", "[0-9]", "[^A-Za-z0-9]"] : pattern if can(regex(pattern, var.admin_password))]) >= 3
    )
    error_message = "admin_password must be 12-72 characters and contain characters from at least three of these categories: lowercase, uppercase, number, and special character."
  }
}

variable "create_public_ip" {
  description = "Whether to attach a Static Standard Public IP."
  type        = bool
  default     = false
}

variable "os_disk_type" {
  description = "OS disk storage type (Standard_LRS, StandardSSD_LRS, Premium_LRS)."
  type        = string
  default     = "StandardSSD_LRS"
}

variable "os_disk_size_gb" {
  description = "OS disk size in GB."
  type        = number
  default     = 30
}

variable "data_disk_size_gb" {
  description = "Optional managed data disk size in GB (set > 0 for database VMs)."
  type        = number
  default     = 0
}

variable "data_disk_type" {
  description = "Data disk storage type."
  type        = string
  default     = "StandardSSD_LRS"
}

variable "zone" {
  description = "Optional Availability Zone (1, 2, or 3)."
  type        = string
  default     = null
}

variable "source_image_reference" {
  description = "Linux Marketplace image reference."
  type = object({
    publisher = string
    offer     = string
    sku       = string
    version   = string
  })
  default = {
    publisher = "Canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "server"
    version   = "latest"
  }
}

variable "custom_data" {
  description = "Optional base64-encoded cloud-init script."
  type        = string
  default     = null
}

variable "tags" {
  description = "Tags applied to the VM and associated resources."
  type        = map(string)
  default     = {}
}
