output "DevSubnet1"{
description = "The ID of the development subnet"
value= azurerm_subnet.subnet1.id    
}


output "ProdSubnet2"{
description = "The ID of the production subnet"
value= azurerm_subnet.subnet2.id    
}

#this can be added at the bottom of vnet.tf file to output the subnet IDs for use in other modules or resources.
