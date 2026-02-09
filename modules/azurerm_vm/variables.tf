variable "vm" {
  type = map(object({
    vm_name             = string
    size                = string
    resource_group_name = string
    location            = string
    key_vault_name      = string
    admin_username      = string
    admin_password      = string
    nic_name            = string
    nic_id              = string
    nic_key             = string
    os_disk = list(object({
      caching              = string
      storage_account_type = string
    }))
    source_image_reference = list(object({
      publisher = string
      offer     = string
      sku       = string
      version   = string
    }))

    script_name = optional(string)
  }))
}
