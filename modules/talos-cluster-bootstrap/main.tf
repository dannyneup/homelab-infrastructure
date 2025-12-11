resource "talos_machine_secrets" "this" {}

data "talos_machine_configuration" "controlplane" {
  count            = length(var.controlplane_ips)
  cluster_name     = var.cluster.name
  machine_type     = "controlplane"
  cluster_endpoint = var.cluster.endpoint
  machine_secrets  = talos_machine_secrets.this.machine_secrets
}


data "talos_machine_configuration" "worker" {
  count            = length(var.worker_ips)
  cluster_name     = var.cluster.name
  machine_type     = "worker"
  cluster_endpoint = var.cluster.endpoint
  machine_secrets  = talos_machine_secrets.this.machine_secrets
}

resource "talos_machine_configuration_apply" "controlplane" {
  count = length(var.controlplane_ips)

  client_configuration        = talos_machine_secrets.this.client_configuration
  machine_configuration_input = data.talos_machine_configuration.controlplane[count.index].machine_configuration
  node                        = var.controlplane_ips[count.index]
}

resource "talos_machine_configuration_apply" "worker" {
  count = length(var.worker_ips)

  client_configuration        = talos_machine_secrets.this.client_configuration
  machine_configuration_input = data.talos_machine_configuration.worker[count.index].machine_configuration
  node                        = var.worker_ips[count.index]
}

resource "talos_machine_bootstrap" "this" {
  depends_on = [
    talos_machine_configuration_apply.controlplane,
    talos_machine_configuration_apply.worker
  ]

  node                 = var.controlplane_ips[0]
  client_configuration = talos_machine_secrets.this.client_configuration
}

data "talos_cluster_health" "this" {
  depends_on = [talos_machine_bootstrap.this]

  client_configuration = talos_machine_secrets.this.client_configuration
  endpoints            = var.controlplane_ips
  control_plane_nodes  = var.controlplane_ips
  worker_nodes         = var.worker_ips
}

data "talos_client_configuration" "this" {
  depends_on = [talos_machine_bootstrap.this]

  cluster_name         = var.cluster.name
  client_configuration = talos_machine_secrets.this.client_configuration

  nodes     = concat(var.controlplane_ips, var.worker_ips)
  endpoints = var.controlplane_ips
}

data "talos_cluster_kubeconfig" "this" {
  depends_on = [
    talos_machine_bootstrap.this
  ]
  client_configuration = talos_machine_secrets.this.client_configuration
  node                 = var.controlplane_ips[0]
}
