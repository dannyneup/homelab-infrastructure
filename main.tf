resource "proxmox_virtual_environment_vm" "controlplane" {
  for_each = var.controllers

  node_name = each.value.host_node
  name = each.key

  cpu {
    cores = each.value.cpu
    type = "x86-64-v2"
  }
  memory {
    dedicated = each.value.memory_GiB * 1024
  }
  disk {
    datastore_id = var.proxmox.vm_disk_storage
    size    = "${each.value.boot_drive_size_GiB}G"
    interface = "scsi0"
  }
  initialization {
    ip_config {
      ipv4 {
        address = each.value.ip_cidr
        gateway = var.cluster.node_vlan_gateway_cidr
      }
    }
  }
  agent {
    enabled = true
  }
}