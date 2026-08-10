module "resource_group" {
  source         = "../modules/azurerm_resource_group"
  resource_group = var.resource_group
}

module "storage_account" {
  source          = "../modules/azurerm_storage_account"
  storage_account = var.storage_account
  rg_id           = module.resource_group.rg_id
  rg_name         = module.resource_group.rg_name
  rg_location     = module.resource_group.rg_location
  common_tags     = local.common_tags
}

module "storage_container" {
  source            = "../modules/azurerm_storage_container"
  storage_container = var.storage_container
  storage_id        = module.storage_account.stg_acc_id
}
