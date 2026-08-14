output "subnet_name" {
  value = {
    for k, v in azurerm_subnet.subnet : k => v.name
  }
}

output "subnet_id" {
  value = {
    for k, v in azurerm_subnet.subnet : k => v.id
  }
}