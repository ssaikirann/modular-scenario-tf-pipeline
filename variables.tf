variable "environment_name" {
  description = "The deployment environment name (e.g., dev, staging, prod)"
  type        = string
}

variable "application_name" {
  description = "Name of the app name"
  type        = string
}

variable "resource_group_name" {
  description = "The name of the Azure Resource Group"
  type        = string
}

variable "location" {
  description = "The primary Azure region where resources will be deployed"
  type        = string
  default     = "East US"
}

variable "key_vault_resource_group_name" {
  description = "The name of the Key vault Resource Group"
  type        = string
}

variable "key_vault_name" {
  description = "The name of the Key vault"
  type        = string
}

# variable "storage_account_name" {
#   description = "The globally unique name of the Azure Storage Account"
#   type        = string
# }

variable "vnet_address_space" {
  description = "The list of IPv4 CIDR address spaces assigned to the Virtual Network (e.g., [\"10.0.0.0/16\"])"
  type        = list(string)
}

variable "subnets" {
  description = "Map of subnet names to their list of IPv4 CIDR address prefixes (use 'AzureBastionSubnet' with a /26 or larger prefix for Bastion)"
  type        = map(list(string))
}

variable "security_rules" {
  description = "Map of NSG security rules"
  type = map(object({
    priority                   = number
    direction                  = string # "Inbound" or "Outbound"
    access                     = string # "Allow" or "Deny"
    protocol                   = string # "Tcp", "Udp", or "*"
    destination_port_range     = string
    source_address_prefix      = optional(string, "*")
    destination_address_prefix = optional(string, "*")
  }))
  default = {}
}

# variable "bastion_name" {
#   type        = string
#   description = "Name of the Azure Bastion host."
#   default     = "bastion-vm1"
# }

variable "vm_size" {
  type        = string
  description = "Azure VM size (SKU) for the Linux virtual machine."
  default     = "Standard_D2as_v4"
}

variable "admin_username" {
  type        = string
  description = "Administrator username for the Linux virtual machine."
  default     = "azureuser"
}

variable "os_disk_name" {
  type        = string
  description = "Name of the OS disk attached to the Linux virtual machine."
  default     = "osdisk-vm1"
}

variable "remote_access_users" {
  type        = list(string)
  description = "List of user principal names (UPNs) to add to the Entra ID remote access group."
  default     = []
}