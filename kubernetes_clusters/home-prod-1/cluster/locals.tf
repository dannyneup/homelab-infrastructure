locals {
  cluster_client_configuration = {
    client_authentication = {
      certificate = base64decode(module.talos_cluster_bootstrap.kubeconfig.kubernetes_client_configuration.client_certificate)
      key         = base64decode(module.talos_cluster_bootstrap.kubeconfig.kubernetes_client_configuration.client_key)
    }
    ca_certificate = base64decode(module.talos_cluster_bootstrap.kubeconfig.kubernetes_client_configuration.ca_certificate)
  }
}
