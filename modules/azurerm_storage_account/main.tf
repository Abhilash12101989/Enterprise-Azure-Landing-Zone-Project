resource "azurerm_storage_account" "storage" {
  for_each                        = var.storage_account
  name                            = each.value.name
  resource_group_name             = var.rg_name[each.value.rg_key]
  location                        = var.rg_location[each.value.rg_key]
  account_tier                    = each.value.account_tier
  account_replication_type        = each.value.account_replication_type
  min_tls_version                 = each.value.min_tls_version
  https_traffic_only_enabled      = each.value.https_traffic_only_enabled
  allow_nested_items_to_be_public = each.value.allow_nested_items_to_be_public
  shared_access_key_enabled       = each.value.shared_access_key_enabled
  tags                            = var.common_tags
}

