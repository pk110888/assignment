
resource "azurerm_storage_container" "container" {
  name                  = "remote"
  storage_account_id    = azurerm_storage_account.stg.id
  container_access_type = "private"
}
# resource "azurerm_storage_blob" "blob" {
#   name                   = "terraform.tfstate"
#   storage_account_name   = azurerm_storage_account.stg.name
#   storage_container_name = azurerm_storage_container.container.name
#   type                   = "Block"
#   source                 = "tfstate_file"
# }