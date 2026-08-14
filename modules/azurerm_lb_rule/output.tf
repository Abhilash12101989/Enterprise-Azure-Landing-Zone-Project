output "lb_rule_id" {
  value = {
    for k, v in azurerm_lb_rule.lb_rule : k => v.id
  }
}
