variable "name" {
  type        = string
  description = "Base name suffix for the public IP and NIC (e.g., vm1)"
}

variable "location" {
  type        = string
  description = "Azure region for the public IP and NIC"
}

variable "resource_group_name" {
  type        = string
  description = "Name of the resource group"
}

variable "subnet_id" {
  type        = string
  description = "ID of the subnet where the NIC will be placed"
}
