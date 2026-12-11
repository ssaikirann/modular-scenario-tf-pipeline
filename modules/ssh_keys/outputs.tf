output "public_key_openssh" {
  value       = tls_private_key.ssh_key.public_key_openssh
  description = "The OpenSSH public key generated for SSH authentication."
}
