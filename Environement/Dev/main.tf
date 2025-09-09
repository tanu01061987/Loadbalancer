module "resource_group" {
  source                  = "../../Module/azurerm_resource_group"
  resource_group_name     = "moto_rg1"
  resource_group_location = "Central India"
}
module "Vnet" {
  source                   = "../../Module/azurerm_virtual_network"
  virtual_network_name     = "moto_Vnet"
  resource_group_name      = "moto_rg1"
  virtual_network_location = "Central India"
  address_space            = ["10.0.0.0/16"]
  depends_on               = [module.resource_group]
}

module "VM_subnet" {
  source               = "../../Module/azurerm_subnet"
  subnet_name          = "moto_subnet"
  virtual_network_name = "moto_Vnet"
  resource_group_name  = "moto_rg1"
  address_prefixes     = ["10.0.0.0/25"]
  depends_on           = [module.resource_group, module.Vnet]
}

module "Bastion_subnet" {
  source               = "../../Module/azurerm_subnet"
  subnet_name          = "AzureBastionSubnet"
  virtual_network_name = "moto_Vnet"
  resource_group_name  = "moto_rg1"
  address_prefixes     = ["10.0.1.0/26"]
  depends_on           = [module.resource_group, module.Vnet]
}

module "bastion_public_ip" {
  source              = "../../Module/azurerm_public_ip"
  public_ip_name      = "moto_pip"
  resource_group_name = "moto_rg1"
  public_ip_location  = "Central India"
  depends_on          = [module.resource_group]
}
module "lb_public_ip" {
  source              = "../../Module/azurerm_public_ip"
  public_ip_name      = "moto_pip1"
  resource_group_name = "moto_rg1"
  public_ip_location  = "Central India"
  depends_on          = [module.resource_group]
}
module "NIC1" {
  source = "../../Module/azurerm_NIC"
  # Add only the variables expected by your NIC module, for example:
  nic_name             = "moto_nic1"
  nic_location         = "Central India"
  resource_group_name  = "moto_rg1"
  virtual_network_name = "moto_Vnet"
  subnet_name          = "moto_subnet"
  depends_on           = [module.resource_group, module.VM_subnet]

}

module "NIC2" {
  source = "../../Module/azurerm_NIC"
  # Add only the variables expected by your NIC module, for example:
  nic_name             = "moto_nic2"
  nic_location         = "Central India"
  resource_group_name  = "moto_rg1"
  virtual_network_name = "moto_Vnet"
  subnet_name          = "moto_subnet"
  depends_on           = [module.resource_group, module.VM_subnet]

}
module "bastion" {
  source               = "../../Module/azurerm_bastion"
  bastion_name         = "Moto_bastion"
  bastion_location     = "Central India"
  resource_group_name  = "moto_rg1"
  subnet_name          = "AzureBastionSubnet"
  virtual_network_name = "moto_Vnet"
  public_ip_name       = "moto_pip"
  depends_on           = [module.resource_group, module.Bastion_subnet, module.bastion_public_ip]
}

module "Load_balancer" {
  source = "../../Module/azurerm_load_balancer"
  # Add only the variables expected by your Load Balancer module, for example:
  lb_name             = "moto_lb"
  lb_location         = "Central India"
  resource_group_name = "moto_rg1"
  public_ip_name      = "moto_pip1"
  depends_on          = [module.resource_group, module.lb_public_ip]
}
module "virtual_machine1" {
  source              = "../../Module/azurerm_virtual_machine"
  vm_name             = "motovm1"
  resource_group_name = "moto_rg1"
  vm_location         = "Central India"
  vm_size             = "Standard_B1s"
  admin_username      = "moto"
  admin_password      = "Devops@123456"
  nic_name            = "moto_nic1"
  depends_on          = [module.resource_group, module.NIC1, module.VM_subnet]
}

module "virtual_machine2" {
  source              = "../../Module/azurerm_virtual_machine"
  vm_name             = "motovm2"
  resource_group_name = "moto_rg1"
  vm_location         = "Central India"
  vm_size             = "Standard_B1s"
  admin_username      = "moto"
  admin_password      = "Devops@123456"
  nic_name            = "moto_nic2"
  depends_on          = [module.resource_group, module.NIC2, module.VM_subnet]
}