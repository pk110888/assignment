module "resource_group" {
  source         = "../../Modules/azurerm_resource_group"
  resource_group = var.resource_group
}
module "storage_account" {
  depends_on      = [module.resource_group]
  source          = "../../Modules/azurerm_storage_account"
  storage_account = var.stg
}
# module "container" {
#   depends_on = [module.storage_account]
#   source     = ".."
#   container  = var.container
# }
module "virtual_network" {
  depends_on      = [module.resource_group]
  source          = "../../Modules/azurerm_Vnet"
  virtual_network = var.virtual_network
}

module "nic" {
  depends_on = [module.resource_group, module.virtual_network]
  source     = "../../Modules/azurerm_NIC"
  nic       = var.nic
}
module "virtual_machine" {
  depends_on = [module.nic, module.resource_group]
  source     = "../../Modules/azurerm_vm"
  vms        = var.vms
}
