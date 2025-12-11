output "iso_image_url" {
  type  = string
  value = data.talos_image_factory_urls.this.urls.iso
}

output "schematic_id" {
  type  = string
  value = talos_image_factory_schematic.this.id
}