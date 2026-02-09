# data "azurerm_key_vault_secret" "admin_name" {
#   for_each     = var.vms
#   name         = "vm-admin-username"
#   key_vault_id = each.value
# }

# data "azurerm_key_vault_secret" "admin_password" {
#   for_each     = var.vms
#   name         = "vm-admin-password"
#   key_vault_id = each.value.key_vault_id
# }
# data "azurerm_network_interface" "nic" {
#   for_each            = var.vms
#   name                = each.value.nic_name
#   resource_group_name = each.value.resource_group_name
# }

data "azurerm_key_vault" "kv" {
  for_each            = var.vm
  name                = each.value.key_vault_name
  resource_group_name = each.value.resource_group_name
}

data "azurerm_key_vault_secret" "admin_user" {
  for_each     = var.vm
  name         = each.value.admin_username
  key_vault_id = data.azurerm_key_vault.kv[each.key].id
}

data "azurerm_key_vault_secret" "admin_pass" {
  for_each     = var.vm
  name         = each.value.admin_password
  key_vault_id = data.azurerm_key_vault.kv[each.key].id
}
