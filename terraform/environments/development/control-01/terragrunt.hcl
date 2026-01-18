include {
  path = find_in_parent_folders()
}

terraform {
  source = "../../../modules/proxmox_vm"
}

locals {
  # SSH bootstrap identity (from root terragrunt via Vault)
  ssh = {
    username    = dependency.ssh_bootstrap.outputs.username
    public_keys = dependency.ssh_bootstrap.outputs.public_keys
  }
}

dependency "ssh_bootstrap" {
  config_path = "../../../_shared/ssh-bootstrap"
}

dependency "cloudinit" {
  config_path = "../../../_shared/cloudinit-control"
}

inputs = {
  vm_spec = {
    name        = "control-01"
    description = "Primary control node (development)"

    target_node = "ap201"

    source = {
      type       = "image"
      image_file = "local:iso/jammy-server-cloudimg-amd64.img"
    }

    cpu = {
      cores = 4
    }

    memory = {
      mb = 8192
    }

    network = {
      bridge = "vmbr0"
    }

    disks = {
      0 = {
        storage = "local-zfs"
        size_gb = 50
      }
    }

    cloudinit = {
      enabled = true

      user_data_file_id = dependency.cloudinit.outputs.user_data_file_id

      network = {
        ipconfig0    = "ip=dhcp"
        nameserver   = "1.1.1.1"
        searchdomain = "veilgate.local"
      }
    }
  }
}
