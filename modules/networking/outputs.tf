output "vnet_id" {
  description = "ID of the Virtual Network."
  value       = module.vnet.vnet_id
}

output "vnet_name" {
  description = "Name of the Virtual Network."
  value       = module.vnet.vnet_name
}

output "subnet_ids" {
  description = "Map of tier key to Subnet ID."
  value       = module.vnet.subnet_ids
}

output "nsg_ids" {
  description = "Map of tier key to NSG ID."
  value       = module.nsg.nsg_ids
}
