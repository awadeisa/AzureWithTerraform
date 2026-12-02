terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.6.0"
    }
  }
}

provider "azurerm" {
  features{}
}
resource "azurerm_resource_group" "rg" {
  name     = "terraDemo-Rg"
  location = "Sweden Central"
  tags = {

    enviroment = "dev"
    source = "terraform"
  }
}
resource "azurerm_virtual_network" "example" {
  name                = "example-vnet"
  address_space       = ["10.0.0.0/16"]
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  subnet {
    name           = "subnet1"
    address_prefixes = ["10.0.1.0/24"]
  }
}

resource "azurerm_virtual_network_dns_servers" "example" {
  virtual_network_id = azurerm_virtual_network.example.id
  dns_servers        = ["10.7.7.2", "10.7.7.7", "10.7.7.1"]
}

