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
  description = "VM admin password. Supply it through a secure input, not a committed tfvars file."
  type        = string
  sensitive   = true
}

variable "subnet_ids" {
  type = map(string)
}

variable "public_ip_ids" {
  type = map(string)
}

variable "public_ip_addresses" {
  type = map(string)
}
