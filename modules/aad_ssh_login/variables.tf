variable "aad_ssh_extension_name" {
  type        = string
  description = "Name of the virtual machine extension for Microsoft Entra ID (Azure AD) SSH login."
  default     = "aadsshlogin"
}

variable "virtual_machine_id" {
  type        = string
  description = "Resource ID of the target Linux virtual machine where the extension will be installed."
}

variable "aad_ssh_extension_publisher" {
  type        = string
  description = "Publisher of the AAD SSH login VM extension."
  default     = "Microsoft.Azure.ActiveDirectory"
}

variable "aad_ssh_extension_type" {
  type        = string
  description = "Type name of the AAD SSH login VM extension."
  default     = "AADSSHLoginForLinux"
}

variable "aad_ssh_extension_type_handler_version" {
  type        = string
  description = "Type handler version for the AAD SSH login VM extension."
  default     = "1.0"
}

variable "aad_ssh_extension_auto_upgrade_minor_version" {
  type        = bool
  description = "Whether minor versions of the AAD SSH login extension should be upgraded automatically."
  default     = true
}
