environment_name    = "dev"
application_name    = "myapp"
location            = "East US"
resource_group_name = "rg-dev"
# storage_account_name = "stdlvst0rageaccdevp9"

vnet_address_space = ["10.0.0.0/16"]
subnets = {
  "snet-alpha"         = ["10.0.1.0/24"]
  "AzureBastionSubnet" = ["10.0.2.0/26"]
}

security_rules = {
  "allow-ssh-in"    = { priority = 100, direction = "Inbound", access = "Allow", protocol = "Tcp", destination_port_range = "22" }
  "allow-http-in"   = { priority = 101, direction = "Inbound", access = "Allow", protocol = "Tcp", destination_port_range = "80" }
  "allow-https-out" = { priority = 100, direction = "Outbound", access = "Allow", protocol = "Tcp", destination_port_range = "443" }
}


key_vault_resource_group_name = "rg-myapp-dev-ztpkhd"
key_vault_name                = "kv-myapp-dev-ztpkhd"

remote_access_users = ["azterraform2026_outlook.com#EXT#@azterraform2026outlook.onmicrosoft.com"]
