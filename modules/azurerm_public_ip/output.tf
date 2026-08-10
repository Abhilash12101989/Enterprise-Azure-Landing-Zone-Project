output "pip_id" {
  value = {
    for k, v in azurerm_public_ip.pip : k => v.id
  }
}

output "pip_name" {
  value = {
    for k, v in azurerm_public_ip.pip : k => v.name
  }
}
