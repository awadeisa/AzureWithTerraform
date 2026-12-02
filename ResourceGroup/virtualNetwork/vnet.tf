terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.6.0"
    }
  }
   backend "azurerm" {
    resource_group_name  = "rg-tfdemo"
    storage_account_name = "stg1tfdemo"
    container_name       = "tfcontainer"
    key                  = "demo.terraform.tfstate"
    use_azuread_auth     = true
  }
}


provider "azurerm" {
  features{}
}
resource "azurerm_resource_group" "rg-tfdemo" {
  name     = "terraDemo-Rg"
  location = "Sweden Central"
  tags = {

    enviroment = "dev"
    source = "terraform"
  }
}
resource "azurerm_virtual_network" "virtualNetwork"{
  name                = "vnet1"
  address_space       = ["10.0.0.0/16"]
  location            = azurerm_resource_group.rg-tfdemo.location
  resource_group_name = azurerm_resource_group.rg-tfdemo.name
}

resource "azurerm_subnet" "subnet1" {
  name                 = "dev"
  resource_group_name  = azurerm_resource_group.rg-tfdemo.name
  virtual_network_name = azurerm_virtual_network.virtualNetwork.name
  address_prefixes     = ["10.0.1.0/24"]
}

resource "azurerm_subnet" "subnet2" {
  name                 = "prod"
  resource_group_name  = azurerm_resource_group.rg-tfdemo.name
  virtual_network_name = azurerm_virtual_network.virtualNetwork.name
  address_prefixes     = ["10.0.2.0/24"]
}

resource "azurerm_storage_account" "stgdemo" {
  name                     = "stg1tfdemo"
  resource_group_name      = azurerm_resource_group.rg-tfdemo.name
  location                 = azurerm_resource_group.rg-tfdemo.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}

resource "azurerm_storage_container" "container" {
  name                  = "tfcontainer"
  storage_account_id    = azurerm_storage_account.stgdemo.id
  container_access_type = "private"
}