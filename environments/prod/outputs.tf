output "resource_group_ids" {
  value = module.resource_group.rg_ids
}

output "virtual_network_ids" {
  value = module.virtual_network.vnets_ids
}

output "subnet_ids" {
  value = module.subnets.subnets_ids
}

output "public_ip_ids" {
  value = module.public_ip.public_ips_ids
}

output "network_security_group_ids" {
  value = module.network_security_group.nsg_ids
}

output "linux_vm_ids" {
  value = module.linux_vm.vm_ids
}

output "linux_vm_public_ips" {
  value = module.linux_vm.vm_public_ips
}

output "linux_vm_private_ips" {
  value = module.linux_vm.vm_private_ips
}
