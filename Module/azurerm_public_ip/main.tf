resource "azurerm_public_ip" "App_pip"{
    name = var.public_ip_name
  resource_group_name = var.resource_group_name
  location = var.public_ip_location
  allocation_method = "Static"
  sku = "Standard"
}

