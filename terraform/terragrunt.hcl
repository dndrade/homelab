locals {
  # Load environment-specific variables
  env_vars = read_terragrunt_config(find_in_parent_folders("env.hcl", "empty.hcl"))
  environment = try(local.env_vars.locals.environment, "development")
}

remote_state {
  backend = "local"
  config = {
    path = "${get_repo_root()}/terraform/.terraform-state/${path_relative_to_include()}/terraform.tfstate"
  }
  generate = {
    path      = "backend.tf"
    if_exists = "overwrite_terragrunt"
  }
}

generate "provider" {
  path      = "provider.tf"
  if_exists = "overwrite_terragrunt"
  contents  = <<EOF
terraform {
  required_version = ">= 1.14.0"
  
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = ">= 0.58.1"
    }
    vault = {
      source  = "hashicorp/vault"
      version = ">= 4.0.0"
    }
  }
}

provider "vault" {
  # Configure via environment variables:
  # VAULT_ADDR, VAULT_TOKEN
}

provider "proxmox" {
  # Read credentials from Vault
  endpoint = data.vault_kv_secret_v2.proxmox.data["endpoint"]
  username = data.vault_kv_secret_v2.proxmox.data["username"]
  password = data.vault_kv_secret_v2.proxmox.data["password"]
  
  insecure = try(tobool(data.vault_kv_secret_v2.proxmox.data["insecure"]), false)
  
  ssh {
    agent = true
  }
}

data "vault_kv_secret_v2" "proxmox" {
  mount = "kv"
  name  = "proxmox/credentials"
}
EOF
}

# Retry configuration for transient errors
retryable_errors = [
  "(?s).*connection reset by peer.*",
  "(?s).*ssh.*",
  "(?s).*timeout.*",
]

retry_max_attempts = 3
retry_sleep_interval_sec = 5