variable "name" {
  description = "The name of the Azure Virtual Network"
  type        = string
}

variable "location" {
  description = "The Azure region where the Virtual Network will be created"
  type        = string
}

variable "resource_group_name" {
  description = "The name of the Azure Resource Group in which to create the Virtual Network"
  type        = string
}

variable "address_space" {
  description = "The list of IPv4 CIDR address blocks assigned to the Virtual Network (e.g., [\"10.0.0.0/16\"])"
  type        = list(string)
}

variable "tags" {
  description = "A map of key-value tags to assign to the Virtual Network"
  type        = map(string)
  default     = {}
}
