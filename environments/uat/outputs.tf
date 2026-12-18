output "resource_groups" {
  description = "Map of Resource Group keys to ID, name, and location."
  value       = module.resource_groups.resource_groups
}

output "vnet_id" {
  description = "ID of the Virtual Network."
  value       = module.networking.vnet_id
}

output "subnet_ids" {
  description = "Map of subnet tier to ID."
  value       = module.networking.subnet_ids
}

output "key_vault_uri" {
  description = "URI of the Key Vault."
  value       = module.key_vault.key_vault_uri
}

output "storage_account_name" {
  description = "Name of the Storage Account."
  value       = module.storage_account.storage_account_name
}

output "log_analytics_workspace_id" {
  description = "ID of the Log Analytics Workspace."
  value       = module.log_analytics.workspace_id
}

output "private_dns_zone" {
  description = "Internal Private DNS zone name."
  value       = module.private_dns.zone_name
}

output "azure_firewall_private_ip" {
  description = "Private IP of Azure Firewall, if enabled."
  value       = length(module.azure_firewall) > 0 ? module.azure_firewall[0].private_ip_address : null
}

output "vm_details" {
  description = "Details for frontend, backend, and database VMs."
  value = {
    for tier, vm in module.vms : tier => {
      vm_id      = vm.vm_id
      vm_name    = vm.vm_name
      private_ip = vm.private_ip_address
      public_ip  = vm.public_ip_address
    }
  }
}
