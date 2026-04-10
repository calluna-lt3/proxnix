terraform {
  required_providers {
    proxmox = {
      source                = "bpg/proxmox"
      configuration_aliases = [proxmox]
    }
  }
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
  name      = var.name
  vm_id     = var.id
  node_name = var.virtual_environment.node_name

  on_boot = false

  agent {
    enabled = true
    wait_for_ip {
      ipv4 = true
    }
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
        address = var.address
      }
    }

    user_data_file_id = proxmox_virtual_environment_file.cloud_config.id
  }
}
