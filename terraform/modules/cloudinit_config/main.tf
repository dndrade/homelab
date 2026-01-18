locals {
  user_data = yamlencode({
    hostname = var.hostname

    users = [
      {
        name                = var.ssh.username
        sudo                = "ALL=(ALL) NOPASSWD:ALL"
        shell               = "/bin/bash"
        ssh_authorized_keys = var.ssh.public_keys
      }
    ]

    ssh_pwauth = false
    disable_root = true
  })
}

resource "proxmox_virtual_environment_file" "cloudinit_user_data" {
  content_type = "snippets"
  datastore_id = "local"
  node_name    = "ap201"

  source_raw {
    file_name = "${var.hostname}-user-data.yaml"
    data      = local.user_data
  }
}
