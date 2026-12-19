output "nsg_ids" {
  value = { for key, item in azurerm_network_security_group.this : key => item.id }
}
