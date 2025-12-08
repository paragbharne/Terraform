

# Resource Group
resource "azurerm_resource_group" "dev" {
  name     = "rg-${var.environment}"
  location = var.location
}

# Virtual Network
resource "azurerm_virtual_network" "vnet-01" {
  name                = "vnet-01-${var.environment}"
  address_space       = ["10.0.0.0/16"]
  location            = azurerm_resource_group.dev.location
  resource_group_name = azurerm_resource_group.dev.name
}

# 10 Subnets with indexing
resource "azurerm_subnet" "subnet" {
  count                = 10
  name                 = "subnet-${count.index}"
  resource_group_name  = azurerm_resource_group.dev.name
  virtual_network_name = azurerm_virtual_network.vnet-01.name
  address_prefixes     = ["10.0.${count.index}.0/24"]
}

output "subnet_ids" {
  value = azurerm_subnet.subnet[*].id
}