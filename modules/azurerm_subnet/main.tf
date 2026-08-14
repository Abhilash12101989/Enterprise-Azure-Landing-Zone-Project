resource "azurerm_subnet" "subnet" {
  for_each             = var.subnet
  name                 = each.value.name
  virtual_network_name = var.vnet_name[each.value.vnet_key]
  resource_group_name  = var.rg_name[each.value.rg_key]
  address_prefixes     = each.value.address_prefixes
}