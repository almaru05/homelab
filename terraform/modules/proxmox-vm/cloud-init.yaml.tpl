#cloud-config
hostname: ${hostname}
manage_etc_hosts: true
users:
  - name: ${username}
    groups: sudo
    shell: /bin/bash
    sudo: ['ALL=(ALL) NOPASSWD:ALL']
    ssh_authorized_keys:
    %{ for key in ssh_keys ~}
  - ${key}
    %{ endfor ~}

package_update: true
package_upgrade: true
packages:
  - qemu-guest-agent
  - openssh-server
  - curl
  - wget
  - git
  - htop

runcmd:
  - systemctl enable qemu-guest-agent
  - systemctl start qemu-guest-agent
  - echo "Cloud-init finished"
