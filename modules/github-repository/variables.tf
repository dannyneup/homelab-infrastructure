variable "github_sensitive" {
  type = object({
    access_token = string
  })
  sensitive = true
}

variable "repository" {
  type = object({
    name       = string
    visibility = string
    branches   = list(string)
  })
}