terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.58.0"
    }
  }
}
terraform {
  backend "azurerm" {
    resource_group_name  = "story"
    storage_account_name = "storystg1"
    container_name       = "storycontainer"
    key                  = "terraform.tfstate"
  }
}
provider "azurerm" {
  features {}
  subscription_id = "abb0109a-f57c-47e5-97e9-40ed1129034e"
}

 
