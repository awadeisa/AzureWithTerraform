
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

locals{
    ResourceGroup = "terraDemo-Rg"
    location      = "Sweden Central"
   
}

resource "azurerm_availability_set" "avs1" {
  name                = "available-set1"
  location            = local.location
  resource_group_name = local.ResourceGroup

  platform_fault_domain_count  = 2
  platform_update_domain_count = 5
}

resource "azurerm_availability_set" "avs2" {
  name                = "available-set2"
  location            = local.location
  resource_group_name = local.ResourceGroup
  platform_fault_domain_count  = 2
  platform_update_domain_count = 5
}

resource "azurerm_availability_set" "avs3" {

  name                = "available-set3"
  location            = local.location
  resource_group_name = local.ResourceGroup
  platform_fault_domain_count  = 2
  platform_update_domain_count = 5
}
