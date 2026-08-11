resource "azurerm_network_interface" "nic" {
  for_each            = var.nic
  name                = each.value.name
  location            = var.rg_location[each.value.rg_key]
  resource_group_name = var.rg_name[each.value.rg_key]

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet_id[each.value.subnet_key]
    private_ip_address_allocation = "Dynamic"
  }
  tags = var.common_tags
}