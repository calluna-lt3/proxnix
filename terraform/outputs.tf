output "nixos_ipv4_addrs" {
  value = proxmox_virtual_environment_vm.base_nix_vm[*].ipv4_addresses[1][0]
}
