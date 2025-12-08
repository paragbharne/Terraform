#Linux VM outout variables 

# output "linux_vm_public_ip_addresses" {
#   description = "Public IP addresses of the Linux Virtual Machines"
#   value = azurerm_public_ip.Linux_public_ip[*].ip_address
# }

output "linux_virtual_machine_private_ip" {
  description = "Private IP addresses of the Linux Virtual Machines"
  value       = { for vm in azurerm_network_interface.linux-vm-nic : vm.name => vm.ip_configuration[0].private_ip_address }
}

output "virtual_machine_nic_id" {
  description = "Network Interface IDs of the Linux Virtual Machines"
  value       = azurerm_network_interface.linux-vm-nic[*].id
}


resource "random_password" "linux_vm_password" {
  length  = 16
  special = false
}

# data "azurerm_virtual_network" "vnet" {
#   name = var.vnet_name
#   resource_group_name = var.vnet_resource_group_name
# }


# data "azurerm_subnet" "websubnet" {
#   name                 = var.web_subnet_name
#   virtual_network_name = data.azurerm_virtual_network.vnet.name
#   resource_group_name  = var.vnet_resource_group_name
# }


