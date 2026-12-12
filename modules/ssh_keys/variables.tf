variable "key_vault_id" {
  type        = string
  description = "The ID of the Azure Key Vault where the generated SSH keys will be stored."
}

variable "ssh_private_key_secret_name" {
  type        = string
  description = "The name of the Key Vault secret used to store the private SSH key."
  default     = "ssh-private-key"
}

variable "ssh_public_key_secret_name" {
  type        = string
  description = "The name of the Key Vault secret used to store the public SSH key."
  default     = "ssh-public-key"
}

variable "ssh_key_rsa_bits" {
  type        = number
  description = "Number of RSA bits to use when generating the SSH key pair."
  default     = 4096
}

variable "secret_expiration_date" {
  type        = string
  description = "Expiration date for Key Vault secrets in RFC3339 format (e.g. 2027-12-12T00:00:00Z)."
  default     = "2027-12-12T00:00:00Z"

  validation {
    condition     = can(formatdate("YYYY-MM-DD", var.secret_expiration_date))
    error_message = "secret_expiration_date must be a valid RFC3339 timestamp string (e.g., 2027-12-12T00:00:00Z)."
  }
}
