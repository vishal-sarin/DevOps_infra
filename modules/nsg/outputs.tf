output "nsg_ids" {
  description = "Map of NSG key to Network Security Group ID."
  value       = { for k, n in azurerm_network_security_group.this : k => n.id }
}

output "nsg_names" {
  description = "Map of NSG key to Network Security Group name."
  value       = { for k, n in azurerm_network_security_group.this : k => n.name }
}
