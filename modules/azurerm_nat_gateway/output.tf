output "nat_id" {
  value = {
    for k, v in azurerm_nat_gateway.example : k => v.id
  }
}

output "nat_name" {
  value = {
    for k, v in azurerm_nat_gateway.example : k => v.name
  }
}