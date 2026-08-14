resource "azurerm_nat_gateway_public_ip_association" "example" {
  for_each             = var.pip_nat_assoc
  nat_gateway_id       = var.nat_id[each.value.nat_key]
  public_ip_address_id = var.pip_id[each.value.pip_key]
}