# Built-in policy: Allowed locations
data "azurerm_policy_definition" "allowed_locations" {
  display_name = "Allowed locations"
}

resource "azurerm_management_group_policy_assignment" "allowed_locations" {
  name                 = "enforce-allowed-locations"
  display_name         = "Enforce Allowed Azure Regions"
  management_group_id  = var.target_management_group_id
  policy_definition_id = data.azurerm_policy_definition.allowed_locations.id

  parameters = jsonencode({
    listOfAllowedLocations = {
      value = var.allowed_locations
    }
  })
}

# Built-in policy: Require a tag on resource groups
data "azurerm_policy_definition" "require_rg_tag" {
  display_name = "Require a tag on resource groups"
}

resource "azurerm_management_group_policy_assignment" "require_rg_tags" {
  for_each = toset(var.required_tag_names)

  name                 = "req-rg-tag-${lower(each.value)}"
  display_name         = "Require ${each.value} tag on Resource Groups"
  management_group_id  = var.target_management_group_id
  policy_definition_id = data.azurerm_policy_definition.require_rg_tag.id

  parameters = jsonencode({
    tagName = {
      value = each.value
    }
  })
}
