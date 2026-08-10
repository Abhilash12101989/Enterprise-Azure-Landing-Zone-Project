variable "pip" {
  type = map(object({
    name   = string
    rg_key = string
  }))
}

variable "common_tags" {
  type = map(string)
}

variable "rg_name" {
  type = map(string)
}

variable "rg_location" {
  type = map(string)
}
