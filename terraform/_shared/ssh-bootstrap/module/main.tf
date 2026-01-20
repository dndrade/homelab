data "vault_kv_secret_v2" "ssh_bootstrap" {
  mount = "kv"
  name  = "ssh/bootstrap"
}