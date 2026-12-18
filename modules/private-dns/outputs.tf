output "zone_id" {
  description = "ID of the Private DNS Zone."
  value       = azurerm_private_dns_zone.this.id
}

output "zone_name" {
  description = "Name of the Private DNS Zone."
  value       = azurerm_private_dns_zone.this.name
}
