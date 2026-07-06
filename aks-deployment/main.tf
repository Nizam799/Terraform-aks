module "aks" {
  source    = "../modules/kubernetes"
  aks       = var.aks
  subnet_id = data.azurerm_subnet.subnet.id
  rgname    = data.azurerm_subnet.subnet.resource_group_name
  location  = data.azurerm_subnet.subnet.location
}