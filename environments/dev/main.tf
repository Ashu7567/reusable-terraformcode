module "resource_group" {
  source = "../../modules/azurerm_resource_group"
  rgs    = var.rgs
}

module "virtual_network" {
  depends_on = [module.resource_group]
  source     = "../../modules/azurerm_virtual_network"
  vnets      = var.vnets
}

module "subnets" {
  depends_on = [module.virtual_network]
  source     = "../../modules/azurerm_subnet"
  subnets    = var.subnets
}

module "public_ip" {
  depends_on = [module.resource_group]
  source     = "../../modules/azure_public_IP"
  public_ips = var.public_ips
}

module "network_security_group" {
  depends_on = [module.resource_group]
  source     = "../../modules/azurerm_network_security_group"
  nsgs       = var.nsgs
  subnet_ids = module.subnets.subnets_ids
}

module "linux_vm" {
  depends_on          = [module.network_security_group]
  source              = "../../modules/azurerm_linux_vm"
  linux_vms           = var.linux_vms
  admin_password      = var.admin_password
  subnet_ids          = module.subnets.subnets_ids
  public_ip_ids       = module.public_ip.public_ips_ids
  public_ip_addresses = module.public_ip.public_ips_addresses
}
