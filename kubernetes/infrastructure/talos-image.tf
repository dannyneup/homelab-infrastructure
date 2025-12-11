locals {
  talos_version = var.global_vm_settings.talos_version
  talos_extension_names = [
    "siderolabs/qemu-guest-agent"
  ]
  platform                 = "nocloud"
  architecture             = "amd64"
  talos_image_content_type = "iso"
  talos_image_datastore_id = var.global_vm_settings.iso_storage_datastore_id
}

module "talos_image_url" {
  source          = "../../modules/talos-image-url"
  architecture    = local.architecture
  platform        = local.platform
  talos_version   = local.talos_version
  extension_names = local.talos_extension_names
}

resource "proxmox_virtual_environment_download_file" "talos_image" {
  node_name    = var.global_vm_settings.host_node
  content_type = local.talos_image_content_type
  datastore_id = local.talos_image_datastore_id
  url          = module.talos_image_url.iso_image_url
  file_name    = "talos-${local.talos_version}-${local.platform}-${module.talos_image_url.schematic_id}.iso"
}