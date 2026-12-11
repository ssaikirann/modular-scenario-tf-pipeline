data "azuread_user" "remote_access_users" {
  for_each            = toset(var.remote_access_users)
  user_principal_name = each.value
}

resource "azuread_group" "remote_access_users" {
  display_name     = var.remote_access_group_display_name
  owners           = var.remote_access_group_owners
  security_enabled = var.remote_access_group_security_enabled
}

locals {
  remote_access_users_map = { for idx, element in var.remote_access_users : element => idx }
}

resource "azuread_group_member" "remote_access_users_membership" {
  for_each         = local.remote_access_users_map
  group_object_id  = azuread_group.remote_access_users.object_id
  member_object_id = data.azuread_user.remote_access_users[each.key].object_id
}

resource "azurerm_role_assignment" "entra_id_user_login" {
  scope                = var.vm_resource_id
  role_definition_name = var.entra_ssh_role_definition_name
  principal_id         = azuread_group.remote_access_users.object_id
}




