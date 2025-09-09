data "azurerm_subnet" "bastion_subnet" {
  name                 = var.subnet_name
  virtual_network_name = var.virtual_network_name
  resource_group_name  = var.resource_group_name
}

data "azurerm_public_ip" "bastion_public_ip" {
  name                = var.public_ip_name
  resource_group_name = var.resource_group_name
}