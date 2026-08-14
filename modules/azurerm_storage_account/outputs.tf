output "stg_acc_name" {
  value = {
    for k, v in azurerm_storage_account.storage : k => v.name
  }
}

output "stg_acc_id" {
  value = {
    for k, v in azurerm_storage_account.storage : k => v.id
  }
}

