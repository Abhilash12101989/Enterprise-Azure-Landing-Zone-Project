resource "azurerm_linux_virtual_machine" "vm" {
  for_each            = var.vm
  name                = each.value.name
  resource_group_name = var.rg_name[each.value.rg_key]
  location            = var.rg_location[each.value.rg_key]
  size                = each.value.size
  admin_username      = each.value.admin_username

  disable_password_authentication = true

  admin_ssh_key {
    username   = each.value.admin_username
    public_key = file(pathexpand(each.value.public_key_path))
  }

  network_interface_ids = [
    var.nic_id[each.value.nic_key],
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}