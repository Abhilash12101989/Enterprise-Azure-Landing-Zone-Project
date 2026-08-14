variable "lb_rule" {
  type = map(object({
    lb_key                         = string
    name                           = string
    frontend_ip_configuration_name = string
    backend_pool_key               = string
    probe_key                      = string
    frontend_port                  = number
    backend_port                   = number
    protocol                       = string
  }))
}

variable "lb_id" {
  type = map(string)
}

variable "backend_pool_id" {
  type = map(string)
}

variable "probe_id" {
  type = map(string)
}

