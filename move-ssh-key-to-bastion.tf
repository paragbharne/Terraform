

#Create a Null Resource and Provisioner
resource "null_resource" "null-bastion-ssh" {
  depends_on = [azurerm_virtual_machine.bastion-vm]
  connection {
    type        = "ssh"
    host        = azurerm_public_ip.bastion_public_ip.ip_address
    user        = "azureuser"
    private_key = file("${path.module}/ssh-keys/linux-vm.pem")
  }

  ##File Proviosner : Copies the terraform.pub file to the bastion host
  provisioner "file" {
    source      = "${path.module}/ssh-keys/linux-vm.pem"
    destination = "/tmp/linux-vm.pem"
    on_failure  = "continue"
  }

  provisioner "remote-exec" {
    inline = [
      "sudo chmod 400 /tmp/linux-vm.pem"
    ]
  }
}
