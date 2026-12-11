variable "vm_resource_id" {
  type        = string
  description = "Resource ID of the target Linux virtual machine (scope for the RBAC role assignment)."
}

variable "entra_ssh_role_definition_name" {
  type        = string
  description = "Azure RBAC role definition name assigned to the remote access Entra ID group (e.g., Virtual Machine User Login or Virtual Machine Administrator Login)."
  default     = "Virtual Machine User Login"
}

variable "remote_access_group_display_name" {
  type        = string
  description = "Display name of the Microsoft Entra ID (Azure AD) group for remote SSH access."
  default     = "remote-access-users"
}

variable "remote_access_group_owners" {
  type        = list(string)
  description = "List of Entra ID object IDs that own the remote access group."
}

variable "remote_access_group_security_enabled" {
  type        = bool
  description = "Whether the Entra ID group is security-enabled."
  default     = true
}

variable "remote_access_users" {
  type        = list(string)
  description = "List of user identifiers (such as UPNs) to look up and add as members of the remote access Entra ID group."
  default     = []
}
