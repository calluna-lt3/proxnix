variable "virtual_environment" {
  type = object({
    endpoint    = string
    node_name   = string
    storage_nas = string
    storage_ssd = string
    username    = string
    password    = string
    vm_count    = number
  })
}

variable "name" {
  type = string
}

variable "address" {
  type = string
}

variable "id" {
  type = number
}
