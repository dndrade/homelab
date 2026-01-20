output "user_data_file_id" {
  description = "Cloud-init user data file ID for VM initialization"
  value       = proxmox_virtual_environment_file.cloud_init.id
}

output "file_name" {
  description = "Name of the cloud-init file"
  value       = "cloud-init-${var.hostname}.yaml"
}