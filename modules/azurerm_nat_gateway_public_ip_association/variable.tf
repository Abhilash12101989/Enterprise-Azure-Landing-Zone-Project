variable "pip_nat_assoc" {
  type = map(object({
    nat_key = string
    pip_key = string
  }))
}

variable "nat_id" {
  type = map(string)
}

variable "pip_id" {
  type = map(string)
}