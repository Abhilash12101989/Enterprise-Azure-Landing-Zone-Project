resource "azurerm_subnet_nat_gateway_association" "subnet_nat_assoc" {
  for_each       = var.subnet_nat_assoc
  subnet_id      = var.subnet_id[each.value.subnet_key]
  nat_gateway_id = var.nat_id[each.value.nat_key]
}
