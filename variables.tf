variable "proxmox" {
  type = object({
    endpoint           = string
    insecure           = bool
    vm_disk_datastore_id = optional(string, "local-lvm")
  })
}

variable "proxmox_sensitive" {
  type = object({
    api_token          = string
  })
}

variable "cluster" {
  type = object({
    endpoint = string
    node_vlan_gateway_cidr = string
  })
}

variable "controllers"{
    type = list(object({
        host_node = string
        cpu = number
        memory_GiB = number
        ip_cidr = string
        vm_id = number
        boot_drive_size_GiB = optional(number, 10)
    }))
}

variable "workers"{
    type = list(object({
        host_node = string
        cpu = number
        memory_GiB = number
        ip_cidr = string
        vm_id = number
        boot_drive_size_GiB = optional(number, 10)
    }))
}

variable "gitops" {
  type = object({
    repository_url = string
    branch = string
  })
}

variable "gitops_sensitive" {
  type = object({
    repository_access_token = string
  })
}