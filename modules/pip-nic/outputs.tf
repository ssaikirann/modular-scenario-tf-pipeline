output "nic_id" {
  value = azurerm_network_interface.vm1.id
}

output "public_ip_id" {
  value = azurerm_public_ip.vm1.id
}
