#cloud-config
hostname: ${hostname}
fqdn: ${hostname}.local
manage_etc_hosts: true

users:
  - name: ${username}
    groups: [adm, sudo]
    shell: /bin/bash
    sudo: ALL=(ALL) NOPASSWD:ALL
    ssh_authorized_keys:
%{ for key in public_keys ~}
      - ${key}
%{ endfor ~}

packages:
%{ for package in packages ~}
  - ${package}
%{ endfor ~}

package_update: true
package_upgrade: true

runcmd:
  - systemctl enable qemu-guest-agent
  - systemctl start qemu-guest-agent
  - echo "Cloud-init complete for ${hostname}" > /var/log/cloud-init-complete.log

power_state:
  mode: reboot
  condition: true