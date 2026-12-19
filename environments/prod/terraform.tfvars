rgs = {
  dashboard = {
    name     = "rg-nextops-prod"
    location = "centralindia"
  }
}

vnets = {
  dashboard = {
    name                = "vnet-nextops-prod"
    location            = "centralindia"
    resource_group_name = "rg-nextops-prod"
    address_space       = ["10.30.0.0/16"]
  }
}

subnets = {
  dashboard = {
    name                 = "snet-nextops-prod"
    resource_group_name  = "rg-nextops-prod"
    virtual_network_name = "vnet-nextops-prod"
    address_prefixes     = ["10.30.1.0/24"]
  }
}

public_ips = {
  dashboard = {
    name                = "pip-nextops-prod"
    location            = "centralindia"
    resource_group_name = "rg-nextops-prod"
    allocation_method   = "Static"
    sku                 = "Standard"
  }
}

nsgs = {
  dashboard = {
    name                      = "nsg-nextops-prod"
    location                  = "centralindia"
    resource_group_name       = "rg-nextops-prod"
    subnet_key                = "dashboard"
    ssh_source_address_prefix = "10.30.0.0/16"
  }
}

linux_vms = {
  dashboard = {
    name                         = "vm-nextops-prod"
    location                     = "centralindia"
    resource_group_name          = "rg-nextops-prod"
    size                         = "Standard_B1s"
    admin_username               = "devopsadmin"
    subnet_key                   = "dashboard"
    public_ip_key                = "dashboard"
    image_publisher              = "Canonical"
    image_offer                  = "ubuntu-26_04-lts"
    image_sku                    = "server"
    image_version                = "latest"
    os_disk_storage_account_type = "Standard_LRS"
    os_disk_size_gb              = 20
  }
}
