provider proxmox {
  pm_api_url = var.proxmox_api_url
  pm_api_token_id = var.proxmox_spi_token_id
  pm_api_token_secret = var.proxmox_api_token_secret
  pm_tls_insecure = true
}

provider talos {}

provider "flux" {
  kubernetes = {
    host                   = local.clusterconfig.endpoint
    client_certificate     = local.clusterconfig.authentication.client_certificate
    client_key             = local.clusterconfig.authentication.client_key
    cluster_ca_certificate = local.clusterconfig.authentication.ca_certificate
  }
  git = {
    url    = var.flux_git_url
    branch = var.flux_git_branch
    http = {
      username = var.flux_git_auth_basic_username
      password = var.flux_git_auth_basic_password
    }
  }
}

provider "kubernetes" {
  host                   = local.clusterconfig.endpoint
  client_certificate     = local.clusterconfig.authentication.client_certificate
  client_key             = local.clusterconfig.authentication.client_key
  cluster_ca_certificate = local.clusterconfig.authentication.ca_certificate
}