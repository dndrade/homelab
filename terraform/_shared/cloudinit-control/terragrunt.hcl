terraform {
  source = "../../modules/cloudinit_config"
}

dependency "ssh_bootstrap" {
  config_path = "../ssh-bootstrap"
}

inputs = {
  hostname = "control-01"

  ssh = {
    username    = dependency.ssh_bootstrap.outputs.username
    public_keys = dependency.ssh_bootstrap.outputs.public_keys
  }

  network = {
    ipconfig0 = "ip=dhcp"
  }
}
