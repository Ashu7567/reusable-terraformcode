rgs = {
  dashboard = {
    name     = "rg-nextops-dev"
    location = "centralindia"
  }
}

vnets = {
  dashboard = {
    name                = "vnet-nextops-dev"
    location            = "centralindia"
    resource_group_name = "rg-nextops-dev"
    address_space       = ["10.10.0.0/16"]
  }
}

subnets = {
  dashboard = {
    name                 = "snet-nextops-dev"
    resource_group_name  = "rg-nextops-dev"
    virtual_network_name = "vnet-nextops-dev"
    address_prefixes     = ["10.10.1.0/24"]
  }
}

public_ips = {
  dashboard = {
    name                = "pip-nextops-dev"
    location            = "centralindia"
    resource_group_name = "rg-nextops-dev"
    allocation_method   = "Static"
    sku                 = "Standard"
  }
}

nsgs = {
  dashboard = {
    name                      = "nsg-nextops-dev"
    location                  = "centralindia"
    resource_group_name       = "rg-nextops-dev"
    subnet_key                = "dashboard"
    ssh_source_address_prefix = "10.10.0.0/16"
  }
}

linux_vms = {
  dashboard = {
    name                         = "vm-nextops-dev"
    location                     = "centralindia"
    resource_group_name          = "rg-nextops-dev"
    size                         = "Standard_D2als_v6"
    admin_username               = "devopsadmin"
    subnet_key                   = "dashboard"
    public_ip_key                = "dashboard"
    image_publisher              = "Canonical"
    image_offer                  = "ubuntu-26_04-lts"
    image_sku                    = "server"
    image_version                = "latest"
    os_disk_storage_account_type = "Standard_LRS"
    os_disk_size_gb              = 30
  }
}
