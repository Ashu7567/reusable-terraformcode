output "subnets_ids" {
  value = { for key, item in azurerm_subnet.this : key => item.id }
}
