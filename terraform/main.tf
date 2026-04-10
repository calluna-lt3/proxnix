terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "0.100.0"
    }
  }
}

provider "proxmox" {
  endpoint = var.virtual_environment.endpoint
  # Using self-signed TLS certificate currently
  insecure = true
  username = var.virtual_environment.username
  password = var.virtual_environment.password

  ssh {
    agent = true
  }
}

locals {
  addresses = {
    vpn = {
      cidr = "192.168.66.1/24"
    }
    nas = {
      cidr = "192.168.66.2/24"
    }
  }

  vm_args = [
    for i, k in sort(keys(local.addresses)) : {
      id      = "${format("8%02s", i)}"
      name    = k
      address = local.addresses[k].cidr
    }
  ]
}

module "some_vm" {
  source              = "./nixos-base-vm"
  providers           = { proxmox = proxmox }
  virtual_environment = var.virtual_environment

  for_each = tomap({
    for address in local.vm_args : "${address.id}" => address
  })

  name    = each.value.name
  id      = each.value.id
  address = each.value.address
}
