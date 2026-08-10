variable "subnet_nat_assoc" {
  type = map(object({
    subnet_key = string    
    nat_key    = string
  }))
}

variable "subnet_id" {
  type = map(string)
}

variable "nat_id" {
  type = map(string)
}