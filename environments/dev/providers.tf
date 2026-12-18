terraform {
  required_version = ">= 1.6.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "= 4.81.0"
    }
  }
}

provider "azurerm" {
  subscription_id = "83dd7298-ec1a-412b-8a01-932b59f5bcd9"
  tenant_id       = "79f62226-1170-4ec2-ad10-37f50e840c5a"
  features {}
}
