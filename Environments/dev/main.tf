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
  source      = "../../modules/azurerm_subnet"
  subnet      = var.subnet
  rg_name     = module.resource_group.rg_name
  vnet_name   = module.vnet.vnet_name
  common_tags = local.dev_tags
}

module "nsg" {
  source      = "../../modules/azurerm_nsg"
  nsg         = var.nsg
  rg_location = module.resource_group.rg_location
  rg_name     = module.resource_group.rg_name
  common_tags = local.dev_tags
}

module "nsg_association" {
  source          = "../../modules/azurerm_nsg_association"
  subnet_id       = module.subnet.subnet_id
  nsg_association = var.nsg_association
  nsg_id          = module.nsg.nsg_id
}

module "pip" {
  source      = "../../modules/azurerm_public_ip"
  pip         = var.pip
  rg_location = module.resource_group.rg_location
  rg_name     = module.resource_group.rg_name
  common_tags = local.dev_tags
}

module "nat" {
  source      = "../../modules/azurerm_nat_gateway"
  nat         = var.nat
  rg_location = module.resource_group.rg_location
  rg_name     = module.resource_group.rg_name
  common_tags = local.dev_tags
}

module "pip_nat_assoc" {
  source        = "../../modules/azurerm_nat_gateway_public_ip_association"
  pip_nat_assoc = var.pip_nat_assoc
  nat_id        = module.nat.nat_id
  pip_id        = module.pip.pip_id
}

module "subnet_nat_assoc" {
  source           = "../../modules/azurerm_subnet_nat_gateway_association"
  subnet_nat_assoc = var.subnet_nat_assoc
  subnet_id        = module.subnet.subnet_id
  nat_id           = module.nat.nat_id
}

module "nic" {
  source      = "../../modules/azurerm_nic"
  nic         = var.nic
  rg_location = module.resource_group.rg_location
  rg_name     = module.resource_group.rg_name
  subnet_id   = module.subnet.subnet_id
  common_tags = local.dev_tags
}

module "vm" {
  source      = "../../modules/azurerm_vm"
  vm          = var.vm
  rg_location = module.resource_group.rg_location
  rg_name     = module.resource_group.rg_name
  nic_id      = module.nic.nic_id
  common_tags = local.dev_tags
}

module "int_lb" {
  source      = "../../modules/azurerm_int_load_balancer"
  lb          = var.lb
  rg_location = module.resource_group.rg_location
  rg_name     = module.resource_group.rg_name
  subnet_id   = module.subnet.subnet_id
  pip_id      = module.pip.pip_id
  common_tags = local.dev_tags
}

module "backend_pool" {
  source       = "../../modules/azurerm_lb_backend_address_pool"
  backend_pool = var.backend_pool
  lb_id        = module.int_lb.lb_id
}

module "lb_probe" {
  source   = "../../modules/azurerm_lb_probe"
  lb_probe = var.lb_probe
  lb_id    = module.int_lb.lb_id
}

module "lb_rule" {
  source          = "../../modules/azurerm_lb_rule"
  lb_rule         = var.lb_rule
  lb_id           = module.int_lb.lb_id
  backend_pool_id = module.backend_pool.backend_pool_id
  probe_id        = module.lb_probe.probe_id
}


