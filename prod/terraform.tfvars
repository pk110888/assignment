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
    virtual_network_name = "dev-vnet-002"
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
    admin_username      = "vm1"
    admin_password      = "password1"
    nic_key             = "nic1"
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
      vm_name             = "db-vm"
      resource_group_name = "im_core_cc"
      location            = "centralindia"
      size                = "Standard_F2"
      nic_name            = "nic-db"
      key_vault_name      = "keyvault002os"
      admin_username      = "vm2"
      admin_password      = "password2"
      nic_key             = "nic2"
      os_disk = [
        {
          caching              = "ReadWrite"
          storage_account_type = "Standard_LRS"
        }
      ]
      source_image_reference = [{
        publisher = "Canonical"
        offer     = "UbuntuServer"
        sku       = "22_04-lts"
        version   = "latest"
      }]
    }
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
}
secrets = {
  secret1 = {
    name         = "vm1"
    value        = "azureuser"
    keyvault_key = "key1"
  }

  secret2 = {
    name         = "password1"
    value        = "P@ssw0rd123!"
    keyvault_key = "key1"
  }
}
