resource "azurerm_network_interface" "this" {
  for_each = var.linux_vms

  name                = "${each.value.name}-nic"
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet_ids[each.value.subnet_key]
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = var.public_ip_ids[each.value.public_ip_key]
  }
}

resource "azurerm_linux_virtual_machine" "this" {
  for_each = var.linux_vms

  name                            = each.value.name
  location                        = each.value.location
  resource_group_name             = each.value.resource_group_name
  size                            = each.value.size
  admin_username                  = each.value.admin_username
  admin_password                  = var.admin_password
  network_interface_ids           = [azurerm_network_interface.this[each.key].id]
  disable_password_authentication = false
  tags                            = each.value.tags

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = each.value.os_disk_storage_account_type
    disk_size_gb         = each.value.os_disk_size_gb
  }

  source_image_reference {
    publisher = each.value.image_publisher
    offer     = each.value.image_offer
    sku       = each.value.image_sku
    version   = each.value.image_version
  }

  dynamic "plan" {
    for_each = each.value.plan == null ? [] : [each.value.plan]

    content {
      name      = plan.value.name
      product   = plan.value.product
      publisher = plan.value.publisher
    }
  }
}
