variable "common_tags" {
  type    = map(string)
  default = {}
}

variable "subnet" {
  type = map(object({
    name             = string
    vnet_key         = string
    rg_key           = string
    address_prefixes = list(string)
  }))
}

variable "vnet_name" {
  type = map(string)
}

variable "rg_name" {
  type = map(string)
}

