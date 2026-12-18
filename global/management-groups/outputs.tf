output "root_management_group_id" {
  description = "ID of the root management group."
  value       = azurerm_management_group.root.id
}

output "child_management_group_ids" {
  description = "Map of child management group names to IDs."
  value       = { for k, mg in azurerm_management_group.children : k => mg.id }
}
