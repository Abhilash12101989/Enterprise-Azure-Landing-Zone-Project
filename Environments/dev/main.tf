module "resource_group" {
  source         = "../../modules/azurerm_resource_group"
  resource_group = var.resource_group
  common_tags    = local.dev_tags
}

module "vnet" {
  source          = "../../modules/azurerm_vnet"
  virtual_network = var.virtual_network
  common_tags     = local.dev_tags
  rg_name         = module.resource_group.rg_name
  rg_location     = module.resource_group.rg_location
}

module "subnet" {
  source      = "../../modules/azurerm_subnets"
  subnet      = var.subnet
  rg_name     = module.resource_group.rg_name
  vnet_name   = module.vnet.vnet_name
  common_tags = local.dev_tags
}

module "nsg" {
  source = "../../modules/azurerm_nsg"
  nsg = var.nsg
  rg_location = module.resource_group.rg_location
  rg_name = module.resource_group.rg_name
  common_tags = local.dev_tags
}

module "nsg_association" {
  source = "../../modules/azurerm_nsg_association"
  subnet_id = module.subnet.subnet_id
  nsg_association = var.nsg_association
  nsg_id = module.nsg.nsg_id
}
