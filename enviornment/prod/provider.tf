terraform {
  required_version = ">= 1.3.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "dont-touch-it-rg"
    storage_account_name = "REPLACE_WITH_EXISTING_STORAGE_ACCOUNT"
    container_name       = "REPLACE_WITH_EXISTING_CONTAINER"
    key                  = "prod.tfstate"
  }
}

provider "azurerm" {
  features {}
}
