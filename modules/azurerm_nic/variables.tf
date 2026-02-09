variable "nic" {
  type = map(object({
    name                 = string
    location             = string
    resource_group_name  = string
    subnet_name          = string
    virtual_network_name = string

    auxiliary_sku  = optional(string)
    auxiliary_mode = optional(string)
    tags           = optional(map(string))
    subnet_key     = string
    subnet_id      = string
    ip_configuration = list(object({
      name                          = string
      private_ip_address_allocation = string
    }))
  }))
}
