locals {
  project = "homelab"
}

remote_state {
  backend = "local"
  config = {
    path = "${path_relative_to_include()}/terraform.tfstate"
  }
}

generate "vault_provider" {
  path      = "vault-provider.tf"
  if_exists = "overwrite_terragrunt"
  contents  = <<EOF
terraform {
  required_providers {
    vault = {
      source = "hashicorp/vault"
    }
  }
}

provider "vault" {
  address = var.vault_addr
}
EOF
}

data "vault_kv_secret_v2" "proxmox" {
  mount = "kv"
  name  = "proxmox"
}

generate "provider" {
  path      = "provider.tf"
  if_exists = "overwrite_terragrunt"
  contents  = <<EOF
terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = ">=0.58.1"
    }
  }
}

provider "proxmox" {
  endpoint  = data.vault_kv_secret_v2.proxmox.data["proxmox_api_url"]
  api_token = data.vault_kv_secret_v2.proxmox.data["proxmox_api_token"]
  insecure  = data.vault_kv_secret_v2.proxmox.data["proxmox_tls_insecure"]
}
EOF
}
