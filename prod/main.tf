module "resource_group" {
  source         = "../../Modules/azurerm_resource_group"
  resource_group = var.resource_group
}
module "storage_account" {
  depends_on      = [module.resource_group]
  source          = "../../modules/azurerm_storage_account"
  storage_account = var.stg
}
module "virtual_network" {
  depends_on      = [module.resource_group]
  source          = "../../Modules/azurerm_vnet"
  virtual_network = var.virtual_network
}
module "subnet" {
  depends_on = [module.virtual_network]
  source     = "../../Modules/azurerm_subnet"
  subnets    = var.subnet
}
module "nic" {
  depends_on = [module.subnet]
  source     = "../../Modules/azurerm_nic"
  nic = {
    for k, v in var.nic :
    k => merge(v, {
      subnet_id = module.subnet.subnet_ids[v.subnet_key]
    })
  }
}
module "virtual_machine" {
  depends_on = [module.nic, module.resource_group, module.keyvault_secret, module.keyvault]
  source     = "../../Modules/azurerm_vm"
  vm = {
    for k, v in var.vm :
    k => merge(v, {
      nic_id = module.nic.nic_ids[v.nic_key]
    })
  }
}
module "keyvault" {
  depends_on = [module.resource_group]
  source     = "../../modules/azurerm_key_vault"
  keyvault   = var.keyvault
}
module "keyvault_secret" {
  depends_on = [module.keyvault]
  source     = "../../modules/azurerm_key_vault_secret"
  secrets = {
    for k, v in var.secrets :
    k => merge(v, {
      keyvault_id = module.keyvault.keyvault_ids[v.keyvault_key]
    })
  }
}