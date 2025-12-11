module "talos_cluster_bootstrap" {
  source = "../../../modules/talos-cluster-bootstrap"

  cluster          = var.cluster
  controlplane_ips = var.controlplane_ips
  worker_ips       = var.worker_ips
}

module "github_repository_setup" {
  source = "../../../modules/github-repository"

  github_sensitive = {
    access_token = var.gitops_sensitive.repository_access_token
  }
  repository = {
    name       = var.gitops.repository_name
    visibility = var.gitops.repository_visibility
    branches   = [var.gitops.branch]
  }
}

module "flux_bootstrap" {
  source                       = "../../../modules/flux-bootstrap"
  cluster                      = var.cluster
  cluster_client_configuration = local.cluster_client_configuration
  git = {
    url    = module.github_repository_setup.http_clone_url
    branch = var.gitops.branch
  }
  git_sensitive = {
    access_token = var.gitops_sensitive.repository_access_token
  }
}