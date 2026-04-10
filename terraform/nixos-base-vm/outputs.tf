output "ipv4_address" {
  value = proxmox_virtual_environment_vm.base_nix_vm.ipv4_addresses[1][0]
}
