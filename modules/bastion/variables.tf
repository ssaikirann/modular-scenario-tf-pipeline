variable "bastion_name" {
  type        = string
  description = "The name of the Azure Bastion host."
}

# variable "pip_name" {
#   type        = string
#   description = "The name of the Public IP address associated with the Azure Bastion host."
# }

variable "location" {
  type        = string
  description = "The Azure region where the Bastion resources will be deployed."
}

variable "resource_group_name" {
  type        = string
  description = "The name of the resource group in which to create the Azure Bastion resources."
}

variable "bastion_subnet_id" {
  type        = string
  description = "The resource ID of the subnet dedicated to Azure Bastion (must be named 'AzureBastionSubnet')."
}

# variable "sku" {
#   type        = string
#   default     = "Basic"
#   description = "The SKU of the Azure Bastion host. Possible values are 'Basic' or 'Standard' (required for native client support and SSH tunneling)."
# }

# variable "tags" {
#   type        = map(string)
#   default     = {}
#   description = "A mapping of tags to assign to the Azure Bastion resources."
# }
