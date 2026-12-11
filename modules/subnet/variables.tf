variable "resource_group_name" {
  description = "The name of the Azure Resource Group where the subnets will be created"
  type        = string
}

variable "virtual_network_name" {
  description = "The name of the Virtual Network in which to create the subnets"
  type        = string
}

variable "subnets" {
  description = "Map of subnet names to their list of IPv4 CIDR address prefixes (use key 'AzureBastionSubnet' with a /26 or larger prefix for Bastion)"
  type        = map(list(string))
}
