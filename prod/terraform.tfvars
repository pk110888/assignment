resource_group = {
  rg1 = {
    name       = "im_core_cc"
    location   = "centralindia"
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
    name                             = "imcorestgacc"
    resource_group_name              = "im_core_cc"
    location                         = "centralindia"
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
    location            = "centralindia"
    resource_group_name = "im_core_cc"
    address_space       = ["10.0.0.0/16"]
  }
}
subnet = {
  subnet1 = {
    name                 = "app_subnet"
    resource_group_name  = "im_core_cc"
    virtual_network_name = "im_core_vnet_cc"
    address_prefixes     = ["10.0.1.0/24"]
  }
  subnet2 = {
    name                 = "db_subnet"
    resource_group_name  = "im_core_cc"
    virtual_network_name = "im_core_vnet_cc"
    address_prefixes     = ["10.0.2.0/24"]
  }
}
#Story Key: AZ-TF-04
#Description:Created VNet and multiple subnets using for_each
nic = {
  nic1 = {
    name                 = "nic-app"
    location             = "centralindia"
    resource_group_name  = "im_core_cc"
    subnet_name          = "app_subnet"
    virtual_network_name = "dev-vnet-001"
    auxiliary_sku        = "None"
    auxiliary_mode       = "None"
    subnet_key           = "subnet1"
    ip_configuration = [
      {
        name                          = "internal"
        private_ip_address_allocation = "Dynamic"
      }
    ]
  }
  nic2 = {
    name                 = "nic-db"
    location             = "centralindia"
    resource_group_name  = "im_core_cc"
    subnet_name          = "db_subnet"
    virtual_network_name = "dev-vnet-001"
    subnet_key           = "subnet2"
    ip_configuration = [
      {
        name                          = "internal1"
        private_ip_address_allocation = "Dynamic"
      }
    ]
  }
}
vm = {
  vm1 = {
    vm_name             = "app-vm"
    resource_group_name = "im_core_cc"
    location            = "centralindia"
    size                = "Standard_F2"
    nic_name            = "nic-ap"
    key_vault_name      = "keyvault001os"
    admin_username      = "vm1-user"
    admin_password      = "vm1-pass"
    nic_key             = "nic1"
    os_disk = [
      {
        caching              = "ReadWrite"
        storage_account_type = "Premium_LRS"
      }
    ]
    source_image_reference = [
      {
        publisher = "canonical"
        offer     = "ubuntu-24_04-lts"
        sku       = "server"
        version   = "latest"
      }
    ]
  }
  vm2 = {
    vm_name             = "db-vm"
    resource_group_name = "im_core_cc"
    location            = "centralindia"
    size                = "Standard_F2"
    nic_name            = "nic-db"
    key_vault_name      = "keyvault002os"
    admin_username      = "vm2-user"
    admin_password      = "vm2-pass"
    nic_key             = "nic2"
    os_disk = [
      {
        caching              = "ReadWrite"
        storage_account_type = "Premium_LRS"
      }
    ]
    source_image_reference = [
      {
        publisher = "canonical"
        offer     = "ubuntu-24_04-lts"
        sku       = "server"
        version   = "latest"
      }
    ]
  }
}
keyvault = {
  key1 = {
    name                        = "keyvault001os"
    resource_group_name         = "im_core_cc"
    location                    = "centralindia"
    enabled_for_disk_encryption = "true"
    soft_delete_retention_days  = "7"
    purge_protection_enabled    = "false"
    sku_name                    = "standard"
  }
  key2 = {
    name                        = "keyvault002os"
    resource_group_name         = "im_core_cc"
    location                    = "centralindia"
    enabled_for_disk_encryption = "true"
    soft_delete_retention_days  = "7"
    purge_protection_enabled    = "false"
    sku_name                    = "standard"
  }
}
secrets = {
  vm1_user = {
    name         = "vm1-user"
    value        = "vm1"
    keyvault_key = "key1"
  }
  vm1_pass = {
    name         = "vm1-pass"
    value        = "Password@123"
    keyvault_key = "key1"
  }
  vm2_user = {
    name         = "vm2-user"
    value        = "vm2"
    keyvault_key = "key1"
  }

  vm1_pass = {
    name         = "vm2-pass"
    value        = "Password@123"
    keyvault_key = "key1"
  }
}

