resource "proxmox_virtual_environment_file" "cloud_init" {
  content_type = "snippets"
  datastore_id = var.datastore_id
  node_name    = var.node_name

  source_raw {
    data = templatefile("${path.module}/cloud-init.yaml.tpl", {
      hostname    = var.hostname
      username    = var.ssh.username
      public_keys = var.ssh.public_keys
      packages    = var.packages
    })

    file_name = "cloud-init-${var.hostname}.yaml"
  }
}