#Resource 3: Create a Netowrk Security group and Associate it to the Linux VM and create NSG rule for the same
#Resource 1: Create a NSG

resource "azurerm_network_security_group" "linux-vm-nsg" {
  name                = "${local.resource_name_prefix}-linux-vm-nsg"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
}

#Resource 2: Associate NSG to the Linux VM
resource "azurerm_network_interface_security_group_association" "linux_vm_nsg_ass" {
  count      = var.linux_vm_count
  depends_on = [azurerm_network_security_rule.Linux_vm_inbound_rules]
  #network_interface_id = element(azurerm_network_interface.linux-vm-nic[*].id, count.index)
  network_interface_id      = azurerm_network_interface.linux-vm-nic[count.index].id
  network_security_group_id = azurerm_network_security_group.linux-vm-nsg.id
}


#resource3: Create NSG rules for linux VM
locals {
  linuxvm_nsg_rules_map = {
    "200" : "22"
    "210" : "9091"
  }
}

resource "azurerm_network_security_rule" "Linux_vm_inbound_rules" {
  for_each                    = local.linuxvm_nsg_rules_map
  name                        = "Allow-SSH-Inbound-${each.value}"
  priority                    = each.key
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = each.value
  destination_address_prefix  = "*"
  source_address_prefix       = "*"
  resource_group_name         = azurerm_resource_group.rg.name
  network_security_group_name = azurerm_network_security_group.linux-vm-nsg.name

}