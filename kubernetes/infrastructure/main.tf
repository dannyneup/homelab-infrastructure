resource "proxmox_virtual_environment_vm" "taloscluster_nodes" {
  for_each = { for node in concat(var.taloscluster-controllers, var.taloscluster-workers) : node.id => node }

  name      = each.value.name
  vm_id     = each.value.id
  node_name = var.global_vm_settings.host_node

  tags = var.global_vm_settings.tags

  cpu {
    cores = each.value.cpu_cores
    type  = var.global_vm_settings.cpu_type
  }
  memory {
    dedicated = each.value.ram_GB * 1024
  }
  disk {
    datastore_id = var.global_vm_settings.boot_disk.datastore_id
    size         = each.value.disk_GB
    interface    = var.global_vm_settings.boot_disk.interface
  }
  cdrom {
    file_id   = proxmox_virtual_environment_download_file.talos_image.id
    interface = var.global_vm_settings.iso_cdrom_interface
  }
  boot_order = [var.global_vm_settings.boot_disk.interface, var.global_vm_settings.iso_cdrom_interface]
  network_device {
    bridge = var.global_vm_settings.network.bridge
  }
  initialization {
    ip_config {
      ipv4 {
        # noinspection HILUnresolvedReference
        address = each.value.initialization.ip_config.ipv4.address_cidr
        # noinspection HILUnresolvedReference
        gateway = each.value.initialization.ip_config.ipv4.gateway_ip
      }
    }
  }
  agent {
    enabled = true
  }
}
