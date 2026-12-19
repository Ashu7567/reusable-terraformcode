variable "rgs" {
  type = map(object({
    name     = string
    location = string
  }))
}

variable "vnets" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
  }))
}

variable "subnets" {
  type = map(object({
    name                 = string
    resource_group_name  = string
    virtual_network_name = string
    address_prefixes     = list(string)
  }))
}

variable "public_ips" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    allocation_method   = string
    sku                 = string
  }))
}

variable "nsgs" {
  type = map(object({
    name                      = string
    location                  = string
    resource_group_name       = string
    subnet_key                = string
    ssh_source_address_prefix = string
  }))
}

variable "linux_vms" {
  type = map(object({
    name                         = string
    location                     = string
    resource_group_name          = string
    size                         = string
    admin_username               = string
    subnet_key                   = string
    public_ip_key                = string
    image_publisher              = string
    image_offer                  = string
    image_sku                    = string
    image_version                = string
    os_disk_storage_account_type = string
    os_disk_size_gb              = number
    tags                         = optional(map(string), {})
    plan = optional(object({
      name      = string
      product   = string
      publisher = string
    }), null)
  }))
}

variable "admin_password" {
  description = "VM admin password. Supply via a secure input, not a committed tfvars file."
  type        = string
  sensitive   = true
}
