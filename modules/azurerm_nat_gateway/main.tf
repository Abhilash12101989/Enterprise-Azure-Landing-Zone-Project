resource "azurerm_nat_gateway" "example" {
  for_each            = var.nat
  name                = each.value.name
  resource_group_name = var.rg_name[each.value.rg_key]
  location            = var.rg_location[each.value.rg_key]
  tags                = var.common_tags
}

