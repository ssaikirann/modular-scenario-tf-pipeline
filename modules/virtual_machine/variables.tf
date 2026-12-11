variable "vm_name" {
  type        = string
  description = "Name of the Azure Linux virtual machine."
  default     = "vm1"
}

variable "location" {
  type        = string
  description = "Azure region for the virtual machine."
}

variable "resource_group_name" {
  type        = string
  description = "Name of the resource group where the virtual machine will be created."
}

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

variable "network_interface_ids" {
  type        = list(string)
  description = "List of network interface resource IDs to attach to the virtual machine."
}

variable "ssh_public_key" {
  type        = string
  description = "OpenSSH public key string used for administrative SSH authentication."
}

variable "os_disk_name" {
  type        = string
  description = "Name of the OS disk attached to the virtual machine."
  default     = "osdisk-vm1"
}

variable "os_disk_caching" {
  type        = string
  description = "Caching mode for the OS disk (None, ReadOnly, or ReadWrite)."
  default     = "ReadWrite"
}

variable "os_disk_storage_account_type" {
  type        = string
  description = "Storage account type for the OS disk (e.g., Standard_LRS, StandardSSD_LRS, Premium_LRS)."
  default     = "Standard_LRS"
}

variable "source_image_publisher" {
  type        = string
  description = "Publisher of the OS image."
  default     = "RedHat"
}

variable "source_image_offer" {
  type        = string
  description = "Offer name of the OS image."
  default     = "RHEL"
}

variable "source_image_sku" {
  type        = string
  description = "SKU of the OS image."
  default     = "810-gen2"
}

variable "source_image_version" {
  type        = string
  description = "Version of the OS image."
  default     = "latest"
}
