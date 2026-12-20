resource_group = {
  nextops = {
    name     = "rg-nextops-dev"
    location = "centralindia"
  }
}

virtual_networks = {
  nextops = {
    vnet_name     = "vnet-nextops-dev"
    vnet_location = "centralindia"
    rg_name       = "rg-nextops-dev"
    address_space = ["10.10.0.0/16"]
  }
}

subnets = {
  nextops = {
    subnet_name      = "snet-nextops-dev"
    rg_name          = "rg-nextops-dev"
    vnet_name        = "vnet-nextops-dev"
    address_prefixes = ["10.10.1.0/24"]
  }
}

linux_virtual_machines = {
  nextops = {
    vm_name                     = "vm-nextops-dev"
    location                    = "centralindia"
    rg_name                     = "rg-nextops-dev"
    vm_size                     = "Standard_D2als_v6"
    admin_username              = "devopsadmin"
    subnet_name                 = "snet-nextops-dev"
    vnet_name                   = "vnet-nextops-dev"
    subnet_rg_name              = "rg-nextops-dev"
    ssh_source_address_prefixes = "103.38.53.184/32"
  }
}