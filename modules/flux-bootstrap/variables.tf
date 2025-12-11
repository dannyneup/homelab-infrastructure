variable "cluster" {
  type = object({
    name     = string
    endpoint = string
  })
}

variable "cluster_client_configuration" {
  type = object({
    ca_certificate = string
    client_authentication = object({
      certificate = string
      key         = string
    })
  })
  sensitive = true
}

variable "git" {
  type = object({
    url    = string
    branch = string
  })
}

variable "git_sensitive" {
  type = object({
    access_token = string
  })
  sensitive = true
}