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

variable "rg_location" {
  type = map(string)
}

variable "rg_name" {
  type = map(string)
}

variable "nic_id" {
  type = map(string)
}

variable "common_tags" {
  type = map(string)
}