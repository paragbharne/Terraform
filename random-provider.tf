#Random String resource
resource "random_string" "myrandom" {
  length  = 6
  upper   = false
  special = false
  numeric = false
}


# resource "random_password" "linux_vm_password" {
#     length = 16
#     special = false
# }

# resource "azurerm_key_vault" "linux_vm_password" {
#   name = "vmlinux_vm_password"
#   value = random_password.linux_vm_password.result
#   key_vault_id = azurerm_key_vault.example.id
# }
