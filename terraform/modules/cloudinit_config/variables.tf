variable "hostname" {
  type        = string
  description = "Hostname for the VM"
}

variable "ssh" {
    description = "Bootstrap SSH identity (from Vault)"
    type = object({
        username    = string
        public_keys = list(string)
    })
}

variable "network" {
    description = "Network-related cloud-init settings"
    type = object({
        ipconfig0    = optional(string) # e.g. "ip=dhcp" or "ip=192.168.1.10/24,gw=192.168.1.1"
        nameserver   = optional(string)
        searchdomain = optional(string)
    })
}
