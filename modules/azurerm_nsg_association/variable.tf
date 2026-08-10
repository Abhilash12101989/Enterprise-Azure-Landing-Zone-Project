variable "nsg_association" {
  type = map(object({
    subnet_key = string
    nsg_key    = string
  }))
}

variable "subnet_id" {
  type = map(string)
}

variable "nsg_id" {
  type = map(string)
}