output "workspace_id" {
  description = "Resource ID of the Log Analytics Workspace."
  value       = azurerm_log_analytics_workspace.this.id
}

output "workspace_name" {
  description = "Name of the Log Analytics Workspace."
  value       = azurerm_log_analytics_workspace.this.name
}

output "customer_id" {
  description = "Workspace (Customer) ID used by monitoring agents."
  value       = azurerm_log_analytics_workspace.this.workspace_id
}
