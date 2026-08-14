output "lb_id" {
  value = {
    for k, v in azurerm_lb.int_lb : k => v.id
  }
}

