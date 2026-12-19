output "public_ips_ids" {
  value = { for key, item in azurerm_public_ip.this : key => item.id }
}

output "public_ips_addresses" {
  value = { for key, item in azurerm_public_ip.this : key => item.ip_address }
}
