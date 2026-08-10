resource "azurerm_public_ip" "pip" {
  for_each            = var.pip
  name                = each.value.name
  resource_group_name = var.rg_name[each.value.rg_key]
  location            = var.rg_location[each.value.rg_key]
  allocation_method   = "Static"
  tags                = var.common_tags
}
