resource_group = {
  rg1 = {

    name       = "im_core_cc"
    location   = "central india"
    managed_by = "terraform"
    tags = {
      envoirment = "dev"
      #Story Key: AZ-TF-02
#Description:Create Azure Resource Group created using for_each
          }
  }
}
stg = {
  stg1 = {
    name                             = "imcorestcc"
    resource_group_name              = "im_core_cc"
    location                         = "central india"
    account_tier                     = "Standard"
    account_replication_type         = "GRS"
    account_kind                     = "StorageV2"
    cross_tenant_replication_enabled = false
    access_tier                      = "Cool"
    https_traffic_only_enabled       = true
    min_tls_version                  = "TLS1_0"
  }
    #Story Key: AZ-TF-03
#Description:Provisioned Storage Account inside Resource Group.
  }
virtual_network = {
  vnet1 = {
    name                = "im_core_vnet_cc"
    location            = "central india"
    resource_group_name = "im_core_cc"
    address_space       = ["10.0.0.0/16"]
    subnets = [
      {
        name             = "app_subnet"
        address_prefixes = ["10.0.1.0/24"]
      },
      {
        name             = "db_subnet"
        address_prefixes = ["10.0.2.0/24"]
      }
    ]
  }
}
#Story Key: AZ-TF-04
#Description:Created VNet and multiple subnets using for_each
nic = {
  nic1 = {
    name                 = "nic-app"
    location             = "central india"
    resource_group_name  = "im_core_cc"
    subnet_name          = "app_subnet"
    virtual_network_name = "dev-vnet-001"
    auxiliary_sku        = "None"
    auxiliary_mode       = "None"

    ip_configuration = [
      {
        name                          = "internal"
        private_ip_address_allocation = "Dynamic"
      }
    ]
  }

  nic2 = {
    name                 = "nic-db"
    location             = "central india"
    resource_group_name  = "im_core_cc"
    subnet_name          = "db_subnet"
    virtual_network_name = "dev-vnet-002"

    ip_configuration = [
      {
        name                          = "internal1"
        private_ip_address_allocation = "Dynamic"
      }
    ]
  }
}


vms = {
  vm1 = {
    vm_name             = "app_vm"
    resource_group_name = "im_core_cc"
    location            = "central india"
    size                = "Standard_F2"
    nic_name            = "nic-ap"
    key_name            = "keyvault001os"
    secret_name         = "vm1"
    secret_value        = "password1"
    os_disk = [
      {
        caching              = "ReadWrite"
        storage_account_type = "Standard_LRS"
      }
    ]
    source_image_reference = [
      {
        publisher = "Canonical"
        offer     = "0001-com-ubuntu-server-jammy"
        sku       = "22_04-lts"
        version   = "latest"
      }
    ]
   vm2 = {
    vm_name             = "db_vm"
    resource_group_name = "im_core_cc"
    location            = "central india"
    size                = "Standard_F2"
    nic_name            = "nic-db"
    key_name            = "keyvault002os"
    secret_name         = "vm2"
    secret_value        = "password2"
    os_disk = [
      {
        caching              = "ReadWrite"
        storage_account_type = "Standard_LRS"
      }
    ]
    source_image_reference = [
      {
        publisher = "Canonical"
        offer     = "0001-com-ubuntu-server-jammy"
        sku       = "22_04-lts"
        version   = "latest"
      }
    ]
  }
}
}
keyvault = {
  key1 = {
    name                        = "keyvault001os"
    resource_group_name         = "im_core_cc"
    location                    = "central india"
    enabled_for_disk_encryption = "true"
    soft_delete_retention_days  = "7"
    purge_protection_enabled    = "false"
    sku_name                    = "standard"
  }
}
secrets = {
  secret1 = {
    key_name            = "keyvault001os"
    resource_group_name = "rg-dev-001"
    secret_name         = "vm1"
    secret_value        = "password1"
  }
  secret2 = {
    key_name            = "keyvault001os"
    resource_group_name = "rg-dev-001"
    secret_name         = "vm2"
    secret_value        = "password2"
  }
}

