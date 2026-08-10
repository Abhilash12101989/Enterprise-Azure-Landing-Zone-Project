variable "common_tags" {
  type = map(string)
}
variable "virtual_network" {
  type = map(object({
    name          = string
    rg_key        = string
    address_space = list(string)
  }))
}

variable "rg_name" {
  type = map(string)
}

variable "rg_location" {
  type = map(string)
}
