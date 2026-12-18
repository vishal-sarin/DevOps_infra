locals {
  base_subnets = {
    frontend = {
      name              = "${var.name_prefix}-frontend-snet"
      address_prefixes  = [var.subnet_cidrs.frontend]
      service_endpoints = ["Microsoft.KeyVault", "Microsoft.Storage"]
    }
    backend = {
      name              = "${var.name_prefix}-backend-snet"
      address_prefixes  = [var.subnet_cidrs.backend]
      service_endpoints = ["Microsoft.KeyVault", "Microsoft.Storage"]
    }
    database = {
      name              = "${var.name_prefix}-database-snet"
      address_prefixes  = [var.subnet_cidrs.database]
      service_endpoints = ["Microsoft.Storage"]
    }
  }

  firewall_subnet = var.subnet_cidrs.firewall != null ? {
    firewall = {
      name              = "AzureFirewallSubnet"
      address_prefixes  = [var.subnet_cidrs.firewall]
      service_endpoints = []
    }
  } : {}

  frontend_ssh_rule = length(var.allowed_ssh_cidrs) > 0 ? {
    AllowSSHFromTrusted = {
      priority                = 110
      direction               = "Inbound"
      access                  = "Allow"
      protocol                = "Tcp"
      destination_port_range  = "22"
      source_address_prefixes = var.allowed_ssh_cidrs
    }
  } : {}
}

module "vnet" {
  source = "../virtual-network"

  name                = "${var.name_prefix}-vnet"
  location            = var.location
  resource_group_name = var.resource_group_name
  address_space       = [var.vnet_cidr]
  subnets             = merge(local.base_subnets, local.firewall_subnet)
  tags                = var.tags
}

module "nsg" {
  source = "../nsg"

  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = var.tags

  nsgs = {
    frontend = {
      name      = "${var.name_prefix}-frontend-nsg"
      subnet_id = module.vnet.subnet_ids["frontend"]
      rules = merge(
        {
          AllowWebInbound = {
            priority                = 100
            direction               = "Inbound"
            access                  = "Allow"
            protocol                = "Tcp"
            destination_port_ranges = ["80", "443"]
            source_address_prefixes = var.allowed_web_cidrs
          }
        },
        local.frontend_ssh_rule
      )
    }
    backend = {
      name      = "${var.name_prefix}-backend-nsg"
      subnet_id = module.vnet.subnet_ids["backend"]
      rules = {
        AllowAppFromFrontend = {
          priority               = 100
          direction              = "Inbound"
          access                 = "Allow"
          protocol               = "Tcp"
          destination_port_range = tostring(var.backend_port)
          source_address_prefix  = var.subnet_cidrs.frontend
        }
        AllowSSHFromFrontend = {
          priority               = 110
          direction              = "Inbound"
          access                 = "Allow"
          protocol               = "Tcp"
          destination_port_range = "22"
          source_address_prefix  = var.subnet_cidrs.frontend
        }
        DenyOtherVNetInbound = {
          priority               = 4000
          direction              = "Inbound"
          access                 = "Deny"
          protocol               = "*"
          destination_port_range = "*"
          source_address_prefix  = "VirtualNetwork"
        }
      }
    }
    database = {
      name      = "${var.name_prefix}-database-nsg"
      subnet_id = module.vnet.subnet_ids["database"]
      rules = {
        AllowDBFromBackend = {
          priority               = 100
          direction              = "Inbound"
          access                 = "Allow"
          protocol               = "Tcp"
          destination_port_range = tostring(var.database_port)
          source_address_prefix  = var.subnet_cidrs.backend
        }
        AllowSSHFromBackend = {
          priority               = 110
          direction              = "Inbound"
          access                 = "Allow"
          protocol               = "Tcp"
          destination_port_range = "22"
          source_address_prefix  = var.subnet_cidrs.backend
        }
        DenyOtherVNetInbound = {
          priority               = 4000
          direction              = "Inbound"
          access                 = "Deny"
          protocol               = "*"
          destination_port_range = "*"
          source_address_prefix  = "VirtualNetwork"
        }
      }
    }
  }
}
