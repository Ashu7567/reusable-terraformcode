resource_group = {
  nextops = {
    name     = "rg-nextops-qa"
    location = "centralindia"
  }
}

virtual_networks = {
  nextops = {
    vnet_name     = "vnet-nextops-qa"
    vnet_location = "centralindia"
    rg_name       = "rg-nextops-qa"
    address_space = ["10.20.0.0/16"]
  }
}

subnets = {
  nextops = {
    subnet_name      = "snet-nextops-qa"
    rg_name          = "rg-nextops-qa"
    vnet_name        = "vnet-nextops-qa"
    address_prefixes = ["10.20.1.0/24"]
  }
}

linux_virtual_machines = {
  nextops = {
    vm_name                     = "vm-nextops-qa"
    location                    = "centralindia"
    rg_name                     = "rg-nextops-qa"
    vm_size                     = "Standard_B1s"
    admin_username              = "devopsadmin"
    subnet_name                 = "snet-nextops-qa"
    vnet_name                   = "vnet-nextops-qa"
    subnet_rg_name              = "rg-nextops-qa"
    ssh_source_address_prefixes = "103.38.53.184/32"
  }
}
