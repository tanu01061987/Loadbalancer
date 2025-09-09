variable "subnet_name"{
    description = "name of the subnet"
    type = string
}
variable "virtual_network_name"{
    description = "name of the virtual network name"
    type = string
}
variable "resource_group_name"{
    description = "name of the resource group"
    type = string
}
variable "address_prefixes"{
    description = "range of the IP address prefixes"
    type = list(any)    
}