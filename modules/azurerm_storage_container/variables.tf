variable "storage_container" {
  type = map(object({
    name        = string
    storage_key = string
  }))
}

variable "storage_id" {
  type = map(string)
} 
