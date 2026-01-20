output "vm_id" {
  description = "The ID of the created VM"
  value       = proxmox_virtual_environment_vm.this.id
}

output "vm_name" {
  description = "The name of the created VM"
  value       = proxmox_virtual_environment_vm.this.name
}

output "node_name" {
  description = "The Proxmox node where the VM is deployed"
  value       = proxmox_virtual_environment_vm.this.node_name
}

output "ipv4_addresses" {
  description = "IPv4 addresses assigned to the VM"
  value       = try(proxmox_virtual_environment_vm.this.ipv4_addresses, [])
}

output "ipv6_addresses" {
  description = "IPv6 addresses assigned to the VM"
  value       = try(proxmox_virtual_environment_vm.this.ipv6_addresses, [])
}

output "mac_addresses" {
  description = "MAC addresses of the VM's network interfaces"
  value       = try(proxmox_virtual_environment_vm.this.mac_addresses, [])
}

output "vm_spec" {
  description = "Complete VM specification (for reference)"
  value       = var.vm_spec
  sensitive   = true
}