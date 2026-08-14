resource "azurerm_subnet_network_security_group_association" "example" {
  for_each                  = var.nsg_association
  subnet_id                 = var.subnet_id[each.value.subnet_key]
  network_security_group_id = var.nsg_id[each.value.nsg_key]
}