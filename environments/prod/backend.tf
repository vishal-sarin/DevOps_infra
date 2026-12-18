# Uncomment and configure for remote state in Azure Blob Storage.
#
# terraform {
#   backend "azurerm" {
#     resource_group_name  = "tfstate-rg"
#     storage_account_name = "<unique_tfstate_storage_acct>"
#     container_name       = "tfstate"
#     key                  = "prod/terraform.tfstate"
#   }
# }
