#virtual network outputs
output "virtual_network_name" {
  description = "virtual Network Name"
  value       = azurerm_virtual_network.vnet.name
}

output "virtual_network_id" {
  description = "Virtual Network ID"
  value       = azurerm_virtual_network.vnet.id
}

#subnet output

output "web_subnit_id" {
  description = "Web Subnet ID"
  value       = azurerm_subnet.websubnet.id
}

output "app_subnit_id" {
  description = "App Subnet ID"
  value       = azurerm_subnet.appsubnet.id
}

output "db_subnit_id" {
  description = "DB Subnet ID"
  value       = azurerm_subnet.dbsubnet.id
}
output "bastion_subnit_id" {
  description = "Bastion Subnet ID"
  value       = azurerm_subnet.bastionsubnet.id
}

output "web_subnet_name" {
  description = "Name of the web subnet"
  value       = azurerm_subnet.websubnet.name
}


output "app_subnet_name" {
  description = "Name of the app subnet"
  value       = azurerm_subnet.appsubnet.name
}
output "db_subnet_name" {
  description = "Name of the db subnet"
  value       = azurerm_subnet.dbsubnet.name
}
output "bastion_subnet_name" {
  description = "Name of the bastion subnet"
  value       = azurerm_subnet.bastionsubnet.name
}


#Network Security Group outputs
output "web_subnet_nsg_id" {
  description = "Web Subnet NSG ID"
  value       = azurerm_network_security_group.nwebsubnetsg.id
}

output "web_subnet_nsg_name" {
  description = "Web subnet NSG Name"
  value       = azurerm_network_security_group.nwebsubnetsg.name

}
output "app_subnet_nsg_id" {
  description = "App Subnet NSG ID"
  value       = azurerm_network_security_group.appsubnet-nsg.id
}
output "app_subnet_nsg_name" {
  description = "App subnet NSG Name"
  value       = azurerm_network_security_group.appsubnet-nsg.name

}

output "db_subnet_nsg_id" {
  description = "DB Subnet NSG ID"
  value       = azurerm_network_security_group.dbsubnet-nsg.id
}

output "db_subnet_nsg_name" {
  description = "DB subnet NSG Name"
  value       = azurerm_network_security_group.dbsubnet-nsg.name

}

output "bastion_subnet_nsg_id" {
  description = "Bastion Subnet NSG ID"
  value       = azurerm_network_security_group.bastionsubnet-nsg.id
}

output "bastion_subnet_nsg_name" {
  description = "Bastion subnet NSG Name"
  value       = azurerm_network_security_group.bastionsubnet-nsg.name

}
