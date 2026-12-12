resource "azurerm_network_security_group" "nsg_vm" {
  name                = var.name
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = var.tags

  dynamic "security_rule" {
    for_each = var.security_rules
    content {
      name                       = security_rule.key
      description                = "Rule ${security_rule.key}"
      priority                   = security_rule.value.priority
      direction                  = security_rule.value.direction
      access                     = security_rule.value.access
      protocol                   = security_rule.value.protocol
      source_port_range          = "*"
      destination_port_range     = security_rule.value.destination_port_range
      source_address_prefix      = chomp(data.http.myip.response_body)
      destination_address_prefix = security_rule.value.destination_address_prefix
    }
  }

}

#NSG association with the VM subnet Alpha
resource "azurerm_subnet_network_security_group_association" "alpha_nsg_association" {
  count                     = var.associate_subnet ? 1 : 0
  subnet_id                 = var.subnet_id
  network_security_group_id = azurerm_network_security_group.nsg_vm.id
}

resource "azurerm_network_interface_security_group_association" "vm_nic_nsg" {
  count = var.associate_nic ? 1 : 0

  network_interface_id      = var.network_interface_id
  network_security_group_id = azurerm_network_security_group.nsg_vm.id
}

