resource "azurerm_storage_container" "container" {
  for_each           = var.storage_container
  name               = each.value.name
  storage_account_id = var.storage_id[each.value.storage_key]
}

