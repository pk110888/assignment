terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.58.0"
    }
  }
#   backend "azurerm" {
#     resource_group_name = ""
#     storage_account_name = "abcd1234"
#     container_name       = "tfstate"
#     key                  = "prod.terraform.tfstate" #
#   }
}

provider "azurerm" {
  features {}
  subscription_id = "c57117de-ecc4-4be0-a9e2-4524e8df926e"
}

 