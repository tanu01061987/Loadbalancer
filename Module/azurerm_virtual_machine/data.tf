
data "azurerm_network_interface" "app_nic" {
  name                = var.nic_name
  resource_group_name = var.resource_group_name
}

