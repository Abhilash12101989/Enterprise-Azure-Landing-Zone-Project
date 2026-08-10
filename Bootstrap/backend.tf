terraform {
  backend "azurerm" {
    resource_group_name  = "rg-tfstate-001"
    storage_account_name = "sttfstateajdyvasj001"
    container_name       = "bootstrap-state"
    key                  = "bootstrap.tfstate"
  }
}
