# ==============================
#   Proxmox Provider Variables
# ==============================

variable "vm_spec" {
  description = "Complete VM specification"
  type = object({
    name        = string
    description = optional(string)

    target_node = string

    source = object({
      type        = string               # "image" | "clone"
      clone_vmid  = optional(number)     # required if type == "clone"
      image_file  = optional(string)     # required if type == "image"
    })

    cpu = object({
      cores = number
    })

    memory = object({
      mb = number
    })

    network = object({
      bridge = string
    })

    disks = map(object({
      storage = string
      size_gb = number
    }))

    cloudinit = object({
      enabled           = bool
      user_data_file_id = optional(string)

      network = optional(object({
        ipconfig0    = optional(string)
        nameserver   = optional(string)
        searchdomain = optional(string)
      }), {
        ipconfig0    = "dhcp"
        nameserver   = null
        searchdomain = null
      })

      ssh = optional(object({
        username    = string
        public_keys = list(string)
      }))
    })
  })

  # --- VALIDATIONS ---

  validation {
    condition = contains(["image", "clone"], var.vm_spec.source.type)
    error_message = "vm_spec.source.type must be either 'image' or 'clone'."
  }

  validation {
    condition = (
      var.vm_spec.source.type != "clone"
      || var.vm_spec.source.clone_vmid != null
    )
    error_message = "When source.type is 'clone', source.clone_vmid must be set."
  }

  validation {
    condition = (
      var.vm_spec.source.type != "image"
      || (
        var.vm_spec.source.image_file != null
        && contains(keys(var.vm_spec.disks), "0")
      )
    )
    error_message = "When source.type is 'image', source.image_file must be set and disks['0'] must exist as the boot disk."
  }

  validation {
    condition = (
      !var.vm_spec.cloudinit.enabled
      || var.vm_spec.cloudinit.user_data_file_id != null
    )
    error_message = "When cloudinit.enabled is true, user_data_file_id must be provided."
  }
}