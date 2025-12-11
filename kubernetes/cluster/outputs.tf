output "kubeconfig" {
  value     = module.talos_cluster_bootstrap.kubeconfig
  sensitive = true
}

output "talosconfig" {
  value     = module.talos_cluster_bootstrap.talosconfig
  sensitive = true
}