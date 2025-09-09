
resource "azurerm_linux_virtual_machine" "App_Linux_machine" {
  name                = var.vm_name
  resource_group_name = var.resource_group_name
  location            = var.vm_location
  size                = var.vm_size
  admin_username      = var.admin_username
  admin_password      = var.admin_password
  disable_password_authentication = "false"

  network_interface_ids = [
    data.azurerm_network_interface.app_nic.id
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "UbuntuServer"
    sku       = "18.04-LTS"
    version   = "latest"
  }

 custom_data = base64encode(<<-EOF
    #!/bin/bash
    apt-get update -y
    apt-get install -y nginx git
    systemctl enable nginx
    systemctl start nginx
    git clone https://github.com/devopsinsiders/starbucks-clone.git /tmp/starbucks-clone
    cp -r /tmp/starbucks-clone/* /var/www/html/
EOF
 )
  
}