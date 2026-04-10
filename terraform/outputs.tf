output "ipv4_addresses" {
  value = module.some_vm[*]
}

output "vm_args" {
  value = local.vm_args[*]
}
