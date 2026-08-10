variable "resource_group" {
  type = map(object({
    name     = string
    location = string
  }))
}

variable "storage_account" {
  type = map(object({
    name                            = string
    rg_key                          = string
    account_tier                    = string
    account_replication_type        = string
    min_tls_version                 = optional(string, "TLS1_2")
    https_traffic_only_enabled      = optional(bool, true)
    allow_nested_items_to_be_public = optional(bool, false)
    shared_access_key_enabled       = optional(bool, true)
  }))
}

variable "storage_container" {
  type = map(object({
    name        = string
    storage_key = string
  }))
}