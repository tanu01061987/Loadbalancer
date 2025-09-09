terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.38.0"
    }
  }
  backend "azurerm" {
      resource_group_name  = "Backend_RG"
      storage_account_name = "backendstg72"
      container_name       = "backendconatiner"
      key                  = "terraformprod.tfstate"
   }
}


provider "azurerm" {
  features {}
  subscription_id = "88fc7642-e677-4cd7-b276-4d2f8cc6ad1d"

}