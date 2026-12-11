resource_group_name = "rg-terratest-base"
environment_name    = "dev"
application_name    = "terratest-app"
location            = "northeurope"
vnet_address_space  = ["10.10.0.0/16"]

subnets = {
  "snet-alpha"         = ["10.10.1.0/24"]
  "AzureBastionSubnet" = ["10.10.2.0/26"]
}

key_vault_resource_group_name = "rg-myapp-dev-ztpkhd"
key_vault_name                = "kv-myapp-dev-ztpkhd"

remote_access_users = ["azterraform2026_outlook.com#EXT#@azterraform2026outlook.onmicrosoft.com"]