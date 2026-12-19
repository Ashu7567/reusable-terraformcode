output "vm_ids" {
  value = { for key, vm in azurerm_linux_virtual_machine.this : key => vm.id }
}

output "vm_private_ips" {
  value = { for key, nic in azurerm_network_interface.this : key => nic.private_ip_address }
}

output "vm_public_ips" {
  value = {
    for key, vm in var.linux_vms :
    key => var.public_ip_addresses[vm.public_ip_key]
  }
}
