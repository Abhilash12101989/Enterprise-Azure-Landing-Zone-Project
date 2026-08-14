variable "lb_probe" {
  type = map(object({
    name   = string
    lb_key = string
    port   = number
  }))
}

variable "lb_id" {
  type = map(string)
}
