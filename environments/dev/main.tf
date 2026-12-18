locals {
  name_prefix  = "${var.project_name}-${var.environment}"
  clean_prefix = lower(replace("${var.project_name}${var.environment}", "-", ""))

  common_tags = merge(
    {
      Project     = var.project_name
      Environment = var.environment
      ManagedBy   = "Terraform"
    },
    var.extra_tags
  )
}

module "resource_groups" {
  source = "../../modules/resource-group"

  resource_groups = {
    for k, rg in var.resource_groups : k => {
      name     = "${local.name_prefix}-${coalesce(rg.name_suffix, k)}-rg"
      location = coalesce(rg.location, var.location)
      tags     = rg.tags
    }
  }
  common_tags = local.common_tags
}

module "networking" {
  source = "../../modules/networking"

  name_prefix         = local.name_prefix
  location            = module.resource_groups.locations["network"]
  resource_group_name = module.resource_groups.names["network"]
  vnet_cidr           = var.vnet_cidr
  subnet_cidrs        = var.subnet_cidrs
  allowed_web_cidrs   = var.allowed_web_cidrs
  allowed_ssh_cidrs   = var.allowed_ssh_cidrs
  backend_port        = var.backend_port
  database_port       = var.database_port
  tags                = local.common_tags
}

module "log_analytics" {
  source = "../../modules/log-analytics"

  name                = "${local.name_prefix}-law"
  location            = module.resource_groups.locations["shared"]
  resource_group_name = module.resource_groups.names["shared"]
  retention_in_days   = var.log_retention_days
  tags                = local.common_tags
}

module "key_vault" {
  source = "../../modules/key-vault"

  name                     = "${local.name_prefix}-kv-${var.unique_suffix}"
  location                 = module.resource_groups.locations["shared"]
  resource_group_name      = module.resource_groups.names["shared"]
  purge_protection_enabled = var.key_vault_purge_protection
  principal_id = "8d6fbc3b-9b1a-4e94-8671-f386bca118dc"
  allowed_subnet_ids       = []
  tags                     = local.common_tags
}

module "storage_account" {
  source = "../../modules/storage-account"

  name                = "${local.clean_prefix}st${var.unique_suffix}"
  location            = module.resource_groups.locations["shared"]
  resource_group_name = module.resource_groups.names["shared"]
  replication_type    = var.storage_replication_type
  containers          = ["app-assets", "backups"]
  tags                = local.common_tags
}

module "azure_firewall" {
  count  = var.enable_azure_firewall && var.subnet_cidrs.firewall != null ? 1 : 0
  source = "../../modules/azure-firewall"

  name                = "${local.name_prefix}-fw"
  location            = module.resource_groups.locations["network"]
  resource_group_name = module.resource_groups.names["network"]
  subnet_id           = module.networking.subnet_ids["firewall"]
  tags                = local.common_tags
}

module "vms" {
  source   = "../../modules/virtual-machine"
  for_each = var.vms

  name                = "${local.name_prefix}-${each.key}-vm"
  location            = module.resource_groups.locations["compute"]
  resource_group_name = module.resource_groups.names["compute"]
  subnet_id           = module.networking.subnet_ids[each.key]
  vm_size             = each.value.vm_size
  admin_username      = var.admin_username
  admin_password      = module.key_vault.vm_admin_password
  create_public_ip    = each.value.create_public_ip
  os_disk_type        = each.value.os_disk_type
  os_disk_size_gb     = each.value.os_disk_size_gb
  data_disk_size_gb   = each.value.data_disk_size_gb
  data_disk_type      = each.value.data_disk_type
  zone                = each.value.zone

  tags = merge(
    local.common_tags,
    { Tier = each.key }
  )
}

module "private_dns" {
  source = "../../modules/private-dns"

  zone_name           = "${var.environment}.${var.project_name}.internal"
  resource_group_name = module.resource_groups.names["network"]
  vnet_id             = module.networking.vnet_id
  vnet_link_name      = "${local.name_prefix}-vnet-link"
  a_records           = { for tier, vm in module.vms : tier => [vm.private_ip_address] }
  tags                = local.common_tags
}
