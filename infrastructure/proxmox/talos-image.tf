locals {
  talos_version = var.global_vm_settings.talos_version
  talos_extension_names = [
    "siderolabs/qemu-guest-agent"
  ]
  platform = "nocloud"
  architecture = "amd64"
  talos_image_content_type = "iso"
  talos_image_datastore_id = var.global_vm_settings.iso_storage_datastore_id
}

data "talos_image_factory_extensions_versions" "this" {
  talos_version = local.talos_version
  filters = {
    names = local.talos_extension_names
  }
}

resource "talos_image_factory_schematic" "this" {
  schematic = yamlencode(
    {
      customization = {
        systemExtensions = {
          officialExtensions = data.talos_image_factory_extensions_versions.this.extensions_info.*.name
        }
      }
    }
  )
}

data "talos_image_factory_urls" "this" {
  schematic_id  = talos_image_factory_schematic.this.id
  talos_version = local.talos_version
  platform = local.platform
  architecture = local.architecture
}

resource "proxmox_virtual_environment_download_file" "talos_image" {
  node_name = var.global_vm_settings.host_node
  content_type = local.talos_image_content_type
  datastore_id = local.talos_image_datastore_id
  url = data.talos_image_factory_urls.this.urls.iso
  file_name = "talos-${local.talos_version}-${local.platform}-${talos_image_factory_schematic.this.id}.iso"
}