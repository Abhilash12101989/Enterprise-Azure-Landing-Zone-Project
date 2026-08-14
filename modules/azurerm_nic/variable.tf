variable "nic" {
  type = map(object({
    name                          = string
    rg_key                        = string
    subnet_key                    = string
    private_ip_address_allocation = string
  }))
}

variable "subnet_id" {
  type = map(string)
}

variable "rg_location" {
  type = map(string)
}

variable "rg_name" {
  type = map(string)
}

variable "common_tags" {
  type = map(string)
}