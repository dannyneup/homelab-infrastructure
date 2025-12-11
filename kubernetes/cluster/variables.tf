variable "controlplane_ips" {
  type = list(string)
  default = [
    "10.0.40.11",
    "10.0.40.12",
    "10.0.40.13",
  ]
}

variable "worker_ips" {
  type = list(string)
  default = [
    "10.0.40.14",
    "10.0.40.15",
  ]
}

variable "cluster" {
  type = object({
    name = string
  })
  default = {
    name     = "taloscluster"
    endpoint = "https://10.0.40.11:6443"
  }
}

variable "gitops" {
  type = object({
    repository_name       = string
    repository_visibility = string
    branch                = string
  })
  default = {
    repository_name       = "homelab-k8s-gitops"
    repository_visibility = "public"
    branch                = "main"
  }
}

variable "github_sensitive" {
  type = object({
    access_token = string
  })
  sensitive = true
}

variable "gitops_sensitive" {
  type = object({
    repository_access_token = string
  })
  sensitive = true
}