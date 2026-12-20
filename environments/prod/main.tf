module "resource_group" {
  source         = "../../modules/azurerm_resource_group"
  resource_group = var.resource_group
}

module "virtual_network" {
  depends_on       = [module.resource_group]
  source           = "../../modules/azurerm_virtual_network"
  virtual_networks = var.virtual_networks
}

module "subnets" {
  depends_on = [module.virtual_network]
  source     = "../../modules/azurerm_subnet"
  subnets    = var.subnets
}

module "linux_virtual_machine" {
  depends_on = [module.subnets]
  source     = "../../modules/azurerm_linux_virtual_machine"

  linux_virtual_machines = {
    for name, vm in var.linux_virtual_machines : name => merge(vm, {
      admin_password = var.admin_password[name]
    })
  }
}
