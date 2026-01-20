output "username" {
  value = data.vault_kv_secret_v2.bootstrap.data["username"]
}

output "public_keys" {
  value = split("\n", data.vault_kv_secret_v2.bootstrap.data["public_keys"])
}
