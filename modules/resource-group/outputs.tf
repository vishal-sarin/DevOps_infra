output "resource_groups" {
  description = "Map of Resource Group key to its id, name, and location."
  value = {
    for k, rg in azurerm_resource_group.this : k => {
      id       = rg.id
      name     = rg.name
      location = rg.location
    }
  }
}

output "ids" {
  description = "Map of Resource Group key to ID."
  value       = { for k, rg in azurerm_resource_group.this : k => rg.id }
}

output "names" {
  description = "Map of Resource Group key to name."
  value       = { for k, rg in azurerm_resource_group.this : k => rg.name }
}

output "locations" {
  description = "Map of Resource Group key to location."
  value       = { for k, rg in azurerm_resource_group.this : k => rg.location }
}
