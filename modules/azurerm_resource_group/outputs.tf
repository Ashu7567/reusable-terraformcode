output "rg_ids" {
  value = { for key, group in azurerm_resource_group.this : key => group.id }
}
