output "kubeconfig" {
  value     = data.talos_cluster_kubeconfig.this
  sensitive = true
}

output "talosconfig" {
  value     = data.talos_client_configuration.this
  sensitive = true
}