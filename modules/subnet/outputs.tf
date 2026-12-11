output "subnet_ids" {
  value       = { for k, v in azurerm_subnet.alpha : k => v.id }
  description = "A map of subnet names to their Azure resource IDs."
}
