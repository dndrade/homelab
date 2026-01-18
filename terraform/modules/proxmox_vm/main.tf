resource "proxmox_virtual_environment_vm" "this" {
  name        = var.vm_spec.name
  description = try(var.vm_spec.description, null)
  node_name   = var.vm_spec.target_node

  # --------------------------------------------------
  #             VM source (clone OR image)
  # --------------------------------------------------
  dynamic "clone" {
    for_each = var.vm_spec.source.type == "clone" ? [1] : []
    content {
      vm_id = var.vm_spec.source.clone_vmid
      full  = true
    }
  }

  # --------------------------------------------------
  #                   CPU / Memory
  # --------------------------------------------------
  cpu {
    cores = var.vm_spec.cpu.cores
    type  = "host"
  }

  memory {
    dedicated = var.vm_spec.memory.mb
  }

  # --------------------------------------------------
  #                     Network
  # --------------------------------------------------
  network_device {
    bridge = var.vm_spec.network.bridge
    model  = "virtio"
  }

  # --------------------------------------------------
  #         Boot disk (image-based VMs only)
  # --------------------------------------------------
  dynamic "disk" {
    for_each = var.vm_spec.source.type == "image" ? [1] : []
    content {
      datastore_id = var.vm_spec.disks[0].storage
      file_id      = var.vm_spec.source.image_file
      interface    = "scsi0"
      size         = "${var.vm_spec.disks[0].size_gb}G"
    }
  }

  # --------------------------------------------------
  #       Additional disks (all non-boot disks)
  # --------------------------------------------------
  dynamic "disk" {
    for_each = {
      for k, v in var.vm_spec.disks :
      k => v
      if !(var.vm_spec.source.type == "image" && k == 0)
    }
    content {
      datastore_id = disk.value.storage
      size         = "${disk.value.size_gb}G"
      interface    = "scsi${tonumber(disk.key)}"
    }
  }

  # --------------------------------------------------
  #               Cloud-init wiring
  # --------------------------------------------------
  dynamic "initialization" {
    for_each = var.vm_spec.cloudinit.enabled ? [1] : []
    content {
      user_data_file_id = var.vm_spec.cloudinit.user_data_file_id

      ip_config {
        ipv4 {
          address = try(var.vm_spec.cloudinit.network.ipconfig0, "dhcp")
        }
      }

      dns {
        servers = (
          var.vm_spec.cloudinit.network.nameserver != null
          ? [var.vm_spec.cloudinit.network.nameserver]
          : []
        )
        domain = try(var.vm_spec.cloudinit.network.searchdomain, null)
      }
    }
  }

  # --------------------------------------------------
  #                   Guest agent
  # --------------------------------------------------
  agent {
    enabled = true
  }

  # --------------------------------------------------
  #                    Lifecycle
  # --------------------------------------------------
  lifecycle {
    prevent_destroy = false
  }
}
