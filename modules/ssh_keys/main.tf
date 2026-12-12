resource "tls_private_key" "ssh_key" {
  algorithm = "RSA"
  rsa_bits  = var.ssh_key_rsa_bits
}

resource "azurerm_key_vault_secret" "ssh_private_key" {
  name            = var.ssh_private_key_secret_name
  value           = tls_private_key.ssh_key.private_key_pem
  key_vault_id    = var.key_vault_id
  content_type    = "application/x-pem-file"
  expiration_date = var.secret_expiration_date # e.g. "2027-12-12T00:00:00Z"
}

resource "azurerm_key_vault_secret" "ssh_public_key" {
  name            = var.ssh_public_key_secret_name
  value           = tls_private_key.ssh_key.public_key_openssh
  key_vault_id    = var.key_vault_id
  content_type    = "text/plain"
  expiration_date = var.secret_expiration_date # e.g. "2027-12-12T00:00:00Z"
}
