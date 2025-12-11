variable "proxmox" {
  type = object({
    endpoint = string
    insecure = bool
  })
}

variable "proxmox_sensitive" {
  type = object({
    api_token = string
  })
  sensitive = true
}

variable "global_vm_settings" {
  type = object({
    host_node = string
    tags      = list(string)
    cpu_type  = string
    boot_disk = object({
      datastore_id = string
      interface    = string
    })
    network = object({
      bridge = string
    })
    talos_version            = string
    iso_storage_datastore_id = string
    iso_cdrom_interface      = string
  })
  default = {
    host_node = "pve01"
    tags      = ["terraform_managed"]
    cpu_type  = "x86-64-v2-AES"
    boot_disk = {
      datastore_id = "local-lvm"
      interface    = "scsi0"
    }
    network = {
      bridge = "vmbr40"
    }
    talos_version            = "1.11.5"
    iso_storage_datastore_id = "local"
    iso_cdrom_interface      = "ide3"
  }
}

variable "taloscluster-controllers" {
  type = list(object({
    name = string
    id   = number

    cpu_cores = number
    ram_GB    = number
    disk_GB   = number

    initialization = object({
      ip_config = object({
        ipv4 = object({
          address_cidr = string
          gateway_ip   = string
        })
      })
    })
  }))
  default = [
    {
      name      = "controller-01"
      id        = 1000
      host_node = "pve01"

      cpu_cores = 4
      ram_GB    = 4
      disk_GB   = 10

      initialization = {
        ip_config = {
          ipv4 = {
            address_cidr = "10.0.40.11/24"
            gateway_ip   = "10.0.40.1"
          }
        }
      }
    },
    {
      name = "controller-02"
      id   = 1001

      cpu_cores = 4
      ram_GB    = 4
      disk_GB   = 10

      initialization = {
        ip_config = {
          ipv4 = {
            address_cidr = "10.0.40.12/24"
            gateway_ip   = "10.0.40.1"
          }
        }
      }
    },
    {
      name = "controller-03"
      id   = 1002

      cpu_cores = 4
      ram_GB    = 4
      disk_GB   = 10

      initialization = {
        ip_config = {
          ipv4 = {
            address_cidr = "10.0.40.13/24"
            gateway_ip   = "10.0.40.1"
          }
        }
      }
    }
  ]
}

variable "taloscluster-workers" {
  type = list(object({
    name = string
    id   = number

    cpu_cores = number
    ram_GB    = number
    disk_GB   = number

    initialization = object({
      ip_config = object({
        ipv4 = object({
          address_cidr = string
          gateway_ip   = string
        })
      })
    })
  }))
  default = [
    {
      name = "worker-01"
      id   = 1003

      cpu_cores = 4
      ram_GB    = 4
      disk_GB   = 10

      initialization = {
        ip_config = {
          ipv4 = {
            address_cidr = "10.0.40.14/24"
            gateway_ip   = "10.0.40.1"
          }
        }
      }
    },
    {
      name = "worker-02"
      id   = 1004

      cpu_cores = 4
      ram_GB    = 4
      disk_GB   = 10

      initialization = {
        ip_config = {
          ipv4 = {
            address_cidr = "10.0.40.15/24"
            gateway_ip   = "10.0.40.1"
          }
        }
      }
    },
  ]
}