terraform {
  backend "azurerm" {
    resource_group_name  = "yusuf-rg-ntwrk"
    storage_account_name = "yusufstrgacc01"
    container_name       = "tfstate"
    key                  = "module.terraform.tfstate"
  }
}

