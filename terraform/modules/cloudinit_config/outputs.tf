output "user_data_file_id" {
  description = "Proxmox file ID for cloud-init user-data"
  value       = proxmox_virtual_environment_file.cloudinit_user_data.id
}
