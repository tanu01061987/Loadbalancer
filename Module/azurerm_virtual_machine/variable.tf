variable "vm_name"{
    description = "name of the VM"
    type = string
}
variable "resource_group_name"{
    description = "name of the resource group"
    type = string
}
variable "vm_location"{
    description = "name of the VM location"
    type = string
}

variable "admin_username"{
    description = "usernam of the VM"
    type = string
}
variable "admin_password"{
    description = "password of the VM"
    type = string
}
variable "vm_size"{
    description = "size of the VM"
    type = string
}

variable "nic_name"{
 description = "name of the NIC"
 type = string
}