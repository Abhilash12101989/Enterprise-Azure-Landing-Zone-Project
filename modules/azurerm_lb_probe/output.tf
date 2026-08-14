output "probe_id" {
  value = {
    for k, v in azurerm_lb_probe.lb_probe : k => v.id
  }
}
