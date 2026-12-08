# Azure provider source and version
terraform {
  required_version = ">= 1.12.2"
  required_providers {
    azurerm = {
        source = "hashicorp/azurerm"
        version = "~> 5.16"
    }
  }
  backend "azurerm" {
    resource_group_name  = "rg-tfstate-shared-weu-001"
    storage_account_name = "sttfstatesharedweu003"
    container_name       = "tfstate"
    key                  = "preprodspoke.tfstate"
    use_azuread_auth = true
    
  }
}

provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
  resource_providers_to_register = [
    "Microsoft.Network", 
    "Microsoft.Compute", 
    "Microsoft.Storage", 
    "Microsoft.OperationalInsights", 
    "Microsoft.Insights"]
}