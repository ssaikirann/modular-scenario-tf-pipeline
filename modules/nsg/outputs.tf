output "nsg_id" {
  value       = azurerm_network_security_group.nsg_vm.id
  description = "The resource ID of the Network Security Group."
}
