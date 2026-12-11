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
