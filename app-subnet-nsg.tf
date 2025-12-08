#Resource-1: Create apptier subnet
resource "azurerm_subnet" "appsubnet" {
  name                 = "${azurerm_virtual_network.vnet.name}-${var.app_subnet_name}"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = var.app_subnet_address
}

#Resource-2: Create Network security group for app subnet
resource "azurerm_network_security_group" "appsubnet-nsg" {
  name                = "${azurerm_subnet.appsubnet.name}-nsg"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
}

#Resource-3: Associate NSG to app subnet
resource "azurerm_subnet_network_security_group_association" "appsubnet-nsg-assoc" {
  depends_on                = [azurerm_network_security_rule.app_nsg_rule_inbound]
  subnet_id                 = azurerm_subnet.appsubnet.id
  network_security_group_id = azurerm_network_security_group.appsubnet-nsg.id
}


#Resource-4: Create NSG rules for app subnet NSG

## locals block for security rules
locals {
  app_inbound_ports_map = {
    "100" : "80"
    "110" : "443"
    "120" : "8080"
  }
}
# 80, 443, 8080, 8081, 9090, 22, 9091
resource "azurerm_network_security_rule" "app_nsg_rule_inbound" {
  for_each                    = local.app_inbound_ports_map
  name                        = "Allow-HTTP-Inbound-${each.value}"
  priority                    = each.key
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = each.value
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
  resource_group_name         = azurerm_resource_group.rg.name
  network_security_group_name = azurerm_network_security_group.appsubnet-nsg.name

}

