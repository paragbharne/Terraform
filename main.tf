#use main provider to cretae a resource group
resource "azurerm_resource_group" "myrg" {
  name     = "myrg-01"
  location = "eastus"
}

resource "azurerm_resource_group" "myrg-west" {
  name     = "myrg-west-01"
  location = "westus2"
  provider = azurerm.provider-west-us-2
}

#creating a virtual network in eastus
resource "azurerm_virtual_network" "myvnet" {
  name                = "vnet-1"
  location            = azurerm_resource_group.myrg.location
  resource_group_name = azurerm_resource_group.myrg.name
  address_space = [
    "10.0.0.0/16"
  ]
}

#creating a subnet inside virtual network
resource "azurerm_subnet" "mysubnet" {
  name                 = "subnet-1"
  address_prefixes     = ["10.0.0.0/24"]
  resource_group_name  = azurerm_resource_group.myrg.name
  virtual_network_name = azurerm_virtual_network.myvnet.name
}

#creating public IP
resource "azurerm_public_ip" "myip" {
  name                = "publicip-1"
  location            = azurerm_resource_group.myrg.location
  resource_group_name = azurerm_resource_group.myrg.name
  allocation_method   = "Static"
}

resource "azurerm_network_interface" "mynic" {
  name                = "nic-2"
  location            = azurerm_resource_group.myrg.location
  resource_group_name = azurerm_resource_group.myrg.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.mysubnet.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.myip.id
  }
}
