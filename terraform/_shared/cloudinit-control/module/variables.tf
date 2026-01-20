variable "hostname" {
  description = "Hostname for the cloud-init configuration"
  type        = string
}

variable "node_name" {
  description = "Proxmox node where the snippet will be stored"
  type        = string
}

variable "datastore_id" {
  description = "Datastore ID for storing cloud-init snippet"
  type        = string
  default     = "local"
}

variable "ssh" {
  description = "SSH configuration"
  type = object({
    username    = string
    public_keys = list(string)
  })
}

variable "packages" {
  description = "Additional packages to install"
  type        = list(string)
  default     = ["qemu-guest-agent", "curl", "wget", "vim"]
}