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
  insecure = true # Using self-signed TLS certificate currently
  username = var.virtual_environment.username
  password = var.virtual_environment.password

  ssh {
    agent = true
  }
}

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

data "local_file" "ssh_public_key" {
  filename = pathexpand("~/.ssh/id_ed25519.pub")
}

resource "proxmox_virtual_environment_file" "cloud_config" {
  content_type = "snippets"
  datastore_id = var.virtual_environment.storage_nas
  node_name    = var.virtual_environment.node_name

  source_raw {
    data = <<EOF
#cloud-config
users:
  - default
  - name: nixos
    groups:
      - sudo
    shell: /bin/bash
    ssh_authorized_keys:
      - ${trimspace(data.local_file.ssh_public_key.content)}
    sudo: ALL=(ALL) NOPASSWD:ALL
    EOF

    file_name = "cloud-config.yaml"
  }
}

resource "proxmox_virtual_environment_vm" "base_nix_vm" {
  count     = var.virtual_environment.vm_count
  name      = "nix-${count.index}"
  node_name = var.virtual_environment.node_name
  vm_id     = format("8%02s", count.index)
  on_boot   = false

  agent {
    enabled = true
  }

  cpu {
    cores = 2
  }

  memory {
    dedicated = 2048
  }

  boot_order = ["virtio0", "ide0"]

  disk {
    datastore_id = var.virtual_environment.storage_ssd
    interface    = "virtio0"
    iothread     = true
    discard      = "on"
    size         = 20
  }

  cdrom {
    file_id   = "local:iso/cloud-nixos-minimal-25.11.20260404.36a6011-x86_64-linux.iso"
    interface = "ide0"
  }

  network_device {
    bridge = "vmbr0"
  }

  initialization {
    ip_config {
      ipv4 {
        address = "dhcp"
      }
    }

    user_data_file_id = proxmox_virtual_environment_file.cloud_config.id
  }
}
