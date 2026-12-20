resource_group = {
  nextops = {
    name     = "rg-nextops-prod"
    location = "centralindia"
  }
}

virtual_networks = {
  nextops = {
    vnet_name     = "vnet-nextops-prod"
    vnet_location = "centralindia"
    rg_name       = "rg-nextops-prod"
    address_space = ["10.30.0.0/16"]
  }
}

subnets = {
  nextops = {
    subnet_name      = "snet-nextops-prod"
    rg_name          = "rg-nextops-prod"
    vnet_name        = "vnet-nextops-prod"
    address_prefixes = ["10.30.1.0/24"]
  }
}

linux_virtual_machines = {
  nextops = {
    vm_name                     = "vm-nextops-prod"
    location                    = "centralindia"
    rg_name                     = "rg-nextops-prod"
    vm_size                     = "Standard_B1s"
    admin_username              = "devopsadmin"
    subnet_name                 = "snet-nextops-prod"
    vnet_name                   = "vnet-nextops-prod"
    subnet_rg_name              = "rg-nextops-prod"
    ssh_source_address_prefixes = "103.38.53.184/32"
  }
}
