include "root" {
  path = find_in_parent_folders()
}

terraform {
  source = "${get_repo_root()}/terraform/_shared/ssh-bootstrap/module"
}

# No inputs needed - just reads from Vault
inputs = {}