#Resource 1 : Create a Public IP address 

resource "azurerm_public_ip" "bastion_public_ip" {
  name                = "${local.resource_name_prefix}-bastion-public-ip"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  allocation_method   = "Static"
  sku                 = "Standard"
}

# Resource 2: Create a Network Interface
resource "azurerm_network_interface" "bastion-nic" {
  name                = "${local.resource_name_prefix}-bastion-nic"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.bastionsubnet.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.bastion_public_ip.id
  }
}

# Resource 3: Create a Linux Virtual Machine to act as a Bastion Host
resource "azurerm_virtual_machine" "bastion-vm" {
  name                  = "${local.resource_name_prefix}-bastion-vm"
  resource_group_name   = azurerm_resource_group.rg.name
  location              = azurerm_resource_group.rg.location
  network_interface_ids = [azurerm_network_interface.bastion-nic.id]
  vm_size               = "Standard_B1s"

  delete_os_disk_on_termination = true

  storage_image_reference {
    publisher = "Canonical"
    offer     = "UbuntuServer"
    sku       = "18.04-LTS"
    version   = "latest"
  }

  storage_os_disk {
    caching           = "ReadWrite"
    name              = "${local.resource_name_prefix}-${random_string.myrandom.result}-bastion-os-disk"
    create_option     = "FromImage"
    managed_disk_type = "Standard_LRS"
  }

  os_profile {
    computer_name  = "${local.resource_name_prefix}-bastion-vm"
    admin_username = "azureuser"
  }
  os_profile_linux_config {
    disable_password_authentication = true

    ssh_keys {
      path     = "/home/azureuser/.ssh/authorized_keys"
      key_data = file("${path.module}/ssh-keys/linux-vm.pub")
    }
  }
}