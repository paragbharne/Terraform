#Resource-2: Create Network Interface for Linux VM 

resource "azurerm_network_interface" "linux-vm-nic" {
  count               = var.linux_vm_count
  name                = "${local.resource_name_prefix}-linux-vm-nic-${count.index}"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  ip_configuration {
    name                          = "web-linux-vm-ip-config"
    subnet_id                     = azurerm_subnet.websubnet.id
    private_ip_address_allocation = "Dynamic"
    # public_ip_address_id = azurerm_public_ip.Linux_public_ip.id
  }
}