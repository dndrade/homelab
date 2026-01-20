# terraform {
#   source = "tfr:///hashicorp/terraform//modules/empty?version=1.0.0"
# }

# data "vault_kv_secret_v2" "ssh_bootstrap" {
#   mount = "kv"
#   name  = "ssh/bootstrap"
# }

# output "username" {
#   value = data.vault_kv_secret_v2.ssh_bootstrap.data["username"]
# }

# output "public_keys" {
#   value = data.vault_kv_secret_v2.ssh_bootstrap.data["public_keys"]
# }
terraform {
  source = "./module"
}
