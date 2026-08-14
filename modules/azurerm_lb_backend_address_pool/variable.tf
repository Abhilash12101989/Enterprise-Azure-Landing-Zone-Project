variable "backend_pool" {
  type = map(object({
    name   = string
    lb_key = string
  }))
}

variable "lb_id" {
  type = map(string)
}
