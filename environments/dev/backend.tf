# Uncomment and configure for remote state in Azure Blob Storage.
#
terraform {
  backend "azurerm" {
    subscription_id      = "83dd7298-ec1a-412b-8a01-932b59f5bcd9"
    tenant_id            = "79f62226-1170-4ec2-ad10-37f50e840c5a"
    resource_group_name  = "rg-terraform-backend"
    storage_account_name = "tfstate6fae0aca"
    container_name       = "tfstate"
    key                  = "dev.terraform.tfstate"
    use_azuread_auth     = true
  }
}

