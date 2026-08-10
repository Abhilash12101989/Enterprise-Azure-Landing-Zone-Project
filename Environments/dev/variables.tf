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