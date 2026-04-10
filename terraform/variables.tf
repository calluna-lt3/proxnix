# TODO: find a way to have this variable in module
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
