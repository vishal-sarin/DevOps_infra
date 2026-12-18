output "policy_assignment_ids" {
  description = "IDs of assigned management group policies."
  value = merge(
    { allowed_locations = azurerm_management_group_policy_assignment.allowed_locations.id },
    { for k, a in azurerm_management_group_policy_assignment.require_rg_tags : "tag_${k}" => a.id }
  )
}
