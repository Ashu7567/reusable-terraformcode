output "vnets_ids" {
  value = { for key, item in azurerm_virtual_network.this : key => item.id }
}
