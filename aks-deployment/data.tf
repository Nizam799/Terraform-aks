data "azurerm_virtual_network" "vnet" {
 name                = "MyAksVm-vnet"
 resource_group_name = "aksgroup"
}

data "azurerm_subnet" "subnet" {
 name                 = "default2"
 resource_group_name  = "aksgroup"
 virtual_network_name = data.azurerm_virtual_network.vnet.name
}
