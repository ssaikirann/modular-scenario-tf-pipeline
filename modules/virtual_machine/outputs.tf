output "vm_id" {
  value       = azurerm_linux_virtual_machine.vm.id
  description = "The resource ID of the provisioned Linux virtual machine."
}
