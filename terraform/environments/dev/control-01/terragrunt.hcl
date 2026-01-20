include "root" {
  path = find_in_parent_folders()
}

include "env" {
  path   = find_in_parent_folders("env.hcl")
  expose = true
}

terraform {
  source = "${get_repo_root()}/terraform/modules/proxmox_vm"
}

dependency "cloudinit" {
  config_path = "../../../_shared/cloudinit-control"
  
  mock_outputs = {
    user_data_file_id = "local:snippets/mock-cloud-init.yaml"
  }
  mock_outputs_allowed_terraform_commands = ["validate", "plan"]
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
      "0" = {
        storage = "local-zfs"
        size_gb = 50
      }
    }

    cloudinit = {
      enabled           = true
      user_data_file_id = dependency.cloudinit.outputs.user_data_file_id
      
      network = {
        ipconfig0    = "dhcp"
        nameserver   = null
        searchdomain = null
      }
    }
  }
}