include "root" {
  path = find_in_parent_folders()
}

terraform {
  source = "${get_repo_root()}/terraform/_shared/cloudinit-control/module"
}

dependency "ssh_bootstrap" {
  config_path = "../ssh-bootstrap"
  
  mock_outputs = {
    username    = "ubuntu"
    public_keys = ["ssh-rsa AAAA...mock"]
  }
  mock_outputs_allowed_terraform_commands = ["validate", "plan"]
}

inputs = {
  hostname     = "control-01"
  node_name    = "ap201"
  datastore_id = "local"
  
  ssh = {
    username    = dependency.ssh_bootstrap.outputs.username
    public_keys = dependency.ssh_bootstrap.outputs.public_keys
  }
  
  packages = [
    "qemu-guest-agent",
    "curl",
    "wget",
    "vim",
    "htop",
    "net-tools"
  ]
}