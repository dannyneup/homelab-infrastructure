variable "controlplane_ips" {
  type = list(string)
}

variable "worker_ips" {
  type = list(string)
}

variable "cluster" {
  type = object({
    name     = string
    endpoint = string
  })
}