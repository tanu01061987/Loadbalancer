variable "virtual_network_name" {
    description = "name of the virtual network"
    type = string
}

variable "resource_group_name" {
    description = "name of the resource group"
    type = string
}

variable "virtual_network_location" {
    description = "name of the virtual network"
    type = string
}
variable "address_space" {
    description = "Range of the IP address "
    type = list(any)
}