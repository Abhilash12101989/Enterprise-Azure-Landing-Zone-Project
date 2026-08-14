resource "azurerm_lb" "int_lb" {
  for_each            = var.lb
  name                = each.value.name
  location            = var.rg_location[each.value.rg_key]
  resource_group_name = var.rg_name[each.value.rg_key]
  sku                 = "Standard"

  frontend_ip_configuration {
    name                          = "frontend"
    subnet_id                     = var.subnet_id[each.value.subnet_key]
    private_ip_address            = each.value.private_ip_address
    private_ip_address_allocation = "static"
  }
  tags = var.common_tags
}
