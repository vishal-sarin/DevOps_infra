output "key_vault_id" {
  description = "ID of the Azure Key Vault."
  value       = azurerm_key_vault.this.id
}

output "key_vault_uri" {
  description = "URI of the Azure Key Vault."
  value       = azurerm_key_vault.this.vault_uri
}

output "vm_admin_password" {
  description = "Generated VM administrator password stored in the Key Vault."
  value       = azurerm_key_vault_secret.vm_admin_password.value
  sensitive   = true
}
