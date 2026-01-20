output "username" {
  description = "SSH username for cloud-init"
  value       = data.vault_kv_secret_v2.ssh_bootstrap.data["username"]
}

output "public_keys" {
  description = "List of SSH public keys"
  value       = split("\n", trimspace(data.vault_kv_secret_v2.ssh_bootstrap.data["public_keys"]))
}

output "all_data" {
  description = "All SSH bootstrap data"
  value       = data.vault_kv_secret_v2.ssh_bootstrap.data
  sensitive   = true
}