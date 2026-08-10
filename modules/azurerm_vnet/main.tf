resource "azurerm_virtual_network" "vnet" {
  for_each            = var.virtual_network
  name                = each.value.name
  address_space       = each.value.address_space
  location            = var.rg_location[each.value.rg_key]
  resource_group_name = var.rg_name[each.value.rg_key]
  tags                = var.common_tags
}