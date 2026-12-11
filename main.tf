locals {
  environment_prefix = "${var.environment_name}${random_string.suffix.result}"
  tags = {
    environment = var.environment_name
    application = var.application_name
    managed_by  = "terraform"
  }

}

data "azurerm_client_config" "current" {}


resource "random_string" "suffix" {
  length  = 4
  upper   = false
  special = false
}

resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
  tags     = local.tags
}


# module "storage" {
#   source = "./modules/storage-account"

#   name                     = "st${local.environment_prefix}"
#   resource_group_name      = azurerm_resource_group.rg.name
#   location                 = var.location
#   account_tier             = "Standard"
#   account_replication_type = "LRS"
#   container_names          = ["app-data", "backups"]
#   tags                     = local.tags
# }

# 1. VNet
module "vnet" {
  source              = "./modules/vnet"
  name                = "vnet-${local.environment_prefix}"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  address_space       = var.vnet_address_space
  tags                = local.tags
}
# 2. Subnets (Workload + AzureBastionSubnet)
module "subnets" {
  source               = "./modules/subnet"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = module.vnet.vnet_name
  subnets              = var.subnets
}

# 3. Network Security Group (attached to alpha subnet)

module "nsg" {
  source              = "./modules/nsg"
  name                = "nsg-vm-${local.environment_prefix}"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  associate_subnet    = true
  subnet_id           = module.subnets.subnet_ids["snet-alpha"]
  security_rules      = var.security_rules
  tags                = local.tags
}



# 4. Network Interface
module "vm_nic" {
  source = "./modules/pip-nic"

  name                = "pip-nic-${local.environment_prefix}"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  subnet_id           = module.subnets.subnet_ids["snet-alpha"]
}



#Generate SSH Keys and Storing keys in KeyVault
module "ssh_keys" {
  source = "./modules/ssh_keys"

  key_vault_id = data.azurerm_key_vault.kv.id
}

module "vm" {
  source = "./modules/virtual_machine"

  vm_name               = "vm-${local.environment_prefix}"
  resource_group_name   = azurerm_resource_group.rg.name
  location              = azurerm_resource_group.rg.location
  vm_size               = var.vm_size
  admin_username        = var.admin_username
  network_interface_ids = [module.vm_nic.nic_id]
  ssh_public_key        = module.ssh_keys.public_key_openssh
  os_disk_name          = var.os_disk_name
}

module "aad_ssh_login" {
  source = "./modules/aad_ssh_login"

  virtual_machine_id = module.vm.vm_id
}

module "entra_ssh_rbac" {
  source = "./modules/entra_ssh_rbac"

  vm_resource_id             = module.vm.vm_id
  remote_access_group_owners = [data.azurerm_client_config.current.object_id]
  remote_access_users        = var.remote_access_users
}

# Bastion Host
module "bastion" {
  source              = "./modules/bastion"
  bastion_name        = "bas-${local.environment_prefix}"
  pip_name            = "pip-bas-${local.environment_prefix}"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  bastion_subnet_id   = module.subnets.subnet_ids["AzureBastionSubnet"]
  tags                = local.tags
}