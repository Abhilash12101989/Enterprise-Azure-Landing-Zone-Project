resource "azurerm_lb_probe" "lb_probe" {
  for_each            = var.lb_probe
  loadbalancer_id     = var.lb_id[each.value.lb_key]
  name                = each.value.name
  port                = each.value.port
  request_path        = "/"
  protocol            = "Http"
  interval_in_seconds = 5
  number_of_probes    = 2
}

