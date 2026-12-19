variable "nsgs" {
  type = map(object({
    name                      = string
    location                  = string
    resource_group_name       = string
    subnet_key                = string
    ssh_source_address_prefix = string
  }))
}

variable "subnet_ids" {
  type = map(string)
}
