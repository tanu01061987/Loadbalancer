resource "azurerm_resource_group" "App_RG" {
    name = var.resource_group_name
    location = var.resource_group_location
}

