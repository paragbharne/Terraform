# Terraform

Terraform template for the Linux Virtual Machine creation in azure

Steps 1: We need to create a SSH key for login inside virtual machine

ssh-keygen -m PEM -t rsa -b 4096 -C "myuser@devops10x.com" -f linux-vm.pem

once key is generted we need to grant permission to it 
chmod 400 linux-vm.pem 