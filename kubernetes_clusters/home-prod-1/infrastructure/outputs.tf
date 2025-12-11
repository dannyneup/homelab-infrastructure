output "controlplane_ips" {
  value = [for controller in var.taloscluster-controllers : split("/", controller.initialization.ip_config.ipv4.address_cidr)[0]]
}

output "worker_ips" {
  value = [for worker in var.taloscluster-workers : split("/", worker.initialization.ip_config.ipv4.address_cidr)[0]]
}
