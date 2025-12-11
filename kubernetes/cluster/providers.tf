provider "talos" {}


provider "flux" {
  kubernetes = {
    host                   = local.cluster_endpoint
    client_certificate     = local.clusterconfig.client_authentication.certificate
    client_key             = local.clusterconfig.client_authentication.key
    cluster_ca_certificate = local.clusterconfig.ca_certificate
  }
  git = {
    url    = github_repository.this.http_clone_url
    branch = github_branch_default.this.branch
    http = {
      username = "flux" # ignored when using access token
      password = var.gitops_sensitive.repository_access_token
    }
  }
}
