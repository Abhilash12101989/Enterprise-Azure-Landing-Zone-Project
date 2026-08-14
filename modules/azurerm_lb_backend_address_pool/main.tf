resource "azurerm_lb_backend_address_pool" "address_pool" {
  for_each        = var.backend_pool
  loadbalancer_id = var.lb_id[each.value.lb_key]
  name            = each.value.name
}
