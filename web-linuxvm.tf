#resource 4: create a Linux Virtual Machine
#local blocks for virtual machine

locals {

  Linux_custom_data = <<custom_data
#!/bin/bash
sudo apt update -y
sudo apt install -y apache2
sudo systemctl enable apache2
sudo systemctl start apache2
sudo systemctl stop ufw
sudo systemctl disable ufw
sudo chmod -R 777 /var/www/html

echo "Welcome to stacksimplify - WebVM App1 - VM Hostname: $(hostname)" | sudo tee /var/www/html/index.html
sudo mkdir -p /var/www/html/app1
echo "Welcome to stacksimplify - WebVM App1 - VM Hostname: $(hostname)" | sudo tee /var/www/html/app1/hostname.html
echo "Welcome to stacksimplify - WebVM App1 - App Status Page" | sudo tee /var/www/html/app1/status.html
echo '<!DOCTYPE html> <html> <body style="background-color:rgb(250, 210, 210);"> <h1>Welcome to Stack Simplify - WebVM APP-1 </h1> <p>Terraform Demo</p> <p>Application Version: V1</p> </body></html>' | sudo tee /var/www/html/app1/index.html
curl -H "Metadata:true" --noproxy "*" "http://169.254.169.254/metadata/instance?api-version=2020-09-01" -o /var/www/html/app1/metadata.html
custom_data

}


#Resource 1: Create a Azure Linux Virtual Machine 

resource "azurerm_virtual_machine" "web_linux_vm" {
  count               = var.linux_vm_count
  name                = "${local.resource_name_prefix}-web-linux-vm-${count.index}"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  vm_size             = "Standard_B1s"

  delete_os_disk_on_termination = true
  network_interface_ids         = [element(azurerm_network_interface.linux-vm-nic[*].id, count.index)]

  os_profile {
    computer_name  = "${local.resource_name_prefix}-web-linux-vm-${count.index}"
    admin_username = "azureuser"
    custom_data    = base64encode(local.Linux_custom_data)
    #custom_data = filebase64("${path.module}/script/linux-vm.sh")
  }

  os_profile_linux_config {
    disable_password_authentication = true

    ssh_keys {
      path     = "/home/azureuser/.ssh/authorized_keys"
      key_data = file("${path.module}/ssh-keys/linux-vm.pub")
    }
  }

  storage_image_reference {
    publisher = "Canonical"
    offer     = "UbuntuServer"
    sku       = "18.04-LTS"
    version   = "latest"
  }

  storage_os_disk {
    name              = "${local.resource_name_prefix}-${random_string.myrandom.result}-os-disk${count.index}"
    caching           = "ReadWrite"
    create_option     = "FromImage"
    managed_disk_type = "Standard_LRS"
  }
  #
  # moved into os_profile as custom_data is not allowed at the resource root for this resource
}