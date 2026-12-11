output "resource_group_name" {
  value       = azurerm_resource_group.rg.name
  description = "The name of the created Resource Group."
}

output "vnet_name" {
  value       = module.vnet.vnet_name
  description = "The name of the Virtual Network."
}

output "subnet_ids" {
  value       = module.subnets.subnet_ids
  description = "Map of subnet names to their resource IDs."
}

output "nsg_id" {
  value       = module.nsg.nsg_id
  description = "The resource ID of the VM Network Security Group."
}

output "public_ip_id" {
  value       = module.vm_nic.nic_id
  description = "The ID of the public IP address associated with vm1."
}
