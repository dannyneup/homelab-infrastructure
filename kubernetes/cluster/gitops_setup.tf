module "flux_bootstrap" {
  source                       = "../../modules/flux-bootstrap"
  cluster                      = var.cluster
  cluster_client_configuration = local.cluster_client_configuration
  git = {
    url    = github_repository.this.http_clone_url
    branch = var.gitops.branch
  }
  git_sensitive = {
    access_token = var.gitops_sensitive.repository_access_token
  }

  depends_on = [
    module.talos_cluster_bootstrap,
    github_repository.this
  ]
}