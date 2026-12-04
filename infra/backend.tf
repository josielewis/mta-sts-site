terraform {
  required_version = ">= 1.9"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
  # Values are passed at init time by the pipeline (Lab 4)
  backend "azurerm" {}
}

provider "azurerm" {
  features {}
  storage_use_azuread = true # data-plane calls use Entra ID, not account keys
}
