# Resource-1 : Public IP address for the Linux VM
# resource "azurerm_public_ip" "Linux_public_ip" {
#   name = "${local.resource_name_prefix}-linux-vm-pub-ip"
#   location = azurerm_resource_group.rg.location
#   resource_group_name = azurerm_resource_group.rg.name
#   allocation_method = "Static"
#   sku = "Standard"
#   domain_name_label = "web-linux-vm-${random_string.myrandom.result}"
# }