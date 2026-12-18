output "associated_subscriptions" {
  description = "IDs of management group subscription associations."
  value       = { for k, a in azurerm_management_group_subscription_association.this : k => a.id }
}
