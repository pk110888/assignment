variable "secrets" {
  type = map(object({
    name         = string
    value        = string
    keyvault_id  = string
  }))
}
