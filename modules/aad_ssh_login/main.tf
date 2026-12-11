resource "azurerm_virtual_machine_extension" "aadsshlogin" {
  name                       = var.aad_ssh_extension_name
  virtual_machine_id         = var.virtual_machine_id
  publisher                  = var.aad_ssh_extension_publisher
  type                       = var.aad_ssh_extension_type
  type_handler_version       = var.aad_ssh_extension_type_handler_version
  auto_upgrade_minor_version = var.aad_ssh_extension_auto_upgrade_minor_version
}
