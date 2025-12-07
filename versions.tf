terraform {
  required_version = ">= 1.13.0"
  required_providers {
    proxmox = {
      source = "bpg/proxmox"
      version = "0.89.0"
    }
    talos = {
      source  = "siderolabs/talos"
      version = ">= 0.9.0"
    }
    flux = {
      source  = "fluxcd/flux"
      version = ">= 1.2"
    }
    kubernetes = {
      source = "hashicorp/kubernetes"
      version = "2.38.0"
    }
  }
}