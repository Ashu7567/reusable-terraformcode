rgs = {
  dashboard = {
    name     = "rg-nextops-qa"
    location = "centralindia"
  }
}

vnets = {
  dashboard = {
    name                = "vnet-nextops-qa"
    location            = "centralindia"
    resource_group_name = "rg-nextops-qa"
    address_space       = ["10.20.0.0/16"]
  }
}

subnets = {
  dashboard = {
    name                 = "snet-nextops-qa"
    resource_group_name  = "rg-nextops-qa"
    virtual_network_name = "vnet-nextops-qa"
    address_prefixes     = ["10.20.1.0/24"]
  }
}

public_ips = {
  dashboard = {
    name                = "pip-nextops-qa"
    location            = "centralindia"
    resource_group_name = "rg-nextops-qa"
    allocation_method   = "Static"
    sku                 = "Standard"
  }
}

nsgs = {
  dashboard = {
    name                      = "nsg-nextops-qa"
    location                  = "centralindia"
    resource_group_name       = "rg-nextops-qa"
    subnet_key                = "dashboard"
    ssh_source_address_prefix = "10.20.0.0/16"
  }
}

linux_vms = {
  dashboard = {
    name                         = "vm-nextops-qa"
    location                     = "centralindia"
    resource_group_name          = "rg-nextops-qa"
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
