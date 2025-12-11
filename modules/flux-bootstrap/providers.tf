provider "flux" {
  kubernetes = {
    host                   = var.cluster.endpoint
    cluster_ca_certificate = var.cluster_sensitive.ca_certificate
    client_key             = var.cluster_sensitive.client_authentication.key
    client_certificate     = var.cluster_sensitive.client_authentication.certificate
  }
  git = {
    url    = var.git.url
    branch = var.git.branch
    http = {
      username = "flux" # ignored when using access token
      password = var.git_sensitive.access_token
    }
  }
}
