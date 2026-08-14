resource "azurerm_lb_rule" "lb_rule" {

  for_each = var.lb_rule

  loadbalancer_id = var.lb_id[each.value.lb_key]

  name     = each.value.name
  protocol = each.value.protocol

  frontend_port = each.value.frontend_port
  backend_port  = each.value.backend_port

  frontend_ip_configuration_name = each.value.frontend_ip_configuration_name

  backend_address_pool_ids = [
    var.backend_pool_id[each.value.backend_pool_key]
  ]

  probe_id = var.probe_id[each.value.probe_key]

  disable_outbound_snat = true

  idle_timeout_in_minutes = 4

  floating_ip_enabled = false

  tcp_reset_enabled = true

  load_distribution = "Default"
}