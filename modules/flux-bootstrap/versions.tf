terraform {
  required_version = ">= 1.3"
  required_providers {
    flux = {
      source  = "fluxcd/flux"
      version = "~> 1.7.3"
    }
  }
}