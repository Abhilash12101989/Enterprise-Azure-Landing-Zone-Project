variable "resource_group" {
  type = map(object({
    name     = string
    location = string
  }))
}

variable "virtual_network" {
  type = map(object({
    name          = string
    rg_key        = string
    address_space = list(string)
  }))
}

variable "subnet" {
  type = map(object({
    name             = string
    vnet_key         = string
    rg_key           = string
    address_prefixes = list(string)
  }))
}

variable "nsg" {
  type = map(object({
    name   = string
    rg_key = string
  }))
}

variable "nsg_association" {
  type = map(object({
    subnet_key = string
    nsg_key    = string
  }))
}

variable "pip" {
  type = map(object({
    name   = string
    rg_key = string
  }))
}

variable "nat" {
  type = map(object({
    name   = string
    rg_key = string
  }))
}

variable "pip_nat_assoc" {
  type = map(object({
    nat_key = string
    pip_key = string
  }))
}

variable "subnet_nat_assoc" {
  type = map(object({
    subnet_key = string
    nat_key    = string
  }))
}

variable "nic" {
  type = map(object({
    name                          = string
    rg_key                        = string
    subnet_key                    = string
    private_ip_address_allocation = string
  }))
}

variable "vm" {
  type = map(object({
    name            = string
    rg_key          = string
    nic_key         = string
    size            = string
    admin_username  = string
    public_key_path = string
  }))
}

variable "lb" {
  type = map(object({
    name               = string
    rg_key             = string
    subnet_key         = string
    private_ip_address = string
  }))
}

variable "backend_pool" {
  type = map(object({
    name   = string
    lb_key = string
  }))
}

variable "lb_probe" {
  type = map(object({
    name   = string
    lb_key = string
    port   = number
  }))
}

variable "lb_rule" {
  type = map(object({
    lb_key                         = string
    name                           = string
    frontend_ip_configuration_name = string
    backend_pool_key               = string
    probe_key                      = string
    frontend_port                  = number
    backend_port                   = number
    protocol                       = string
  }))
}