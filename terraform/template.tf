resource "proxmox_virtual_environment_vm" "ubuntu_template" {
  count       = length(var.proxmox_nodes)
  name        = "ubuntu-24-04-template-${count.index}"
  node_name   = var.proxmox_nodes[count.index]
  vm_id       = var.template_vm_id + count.index
  description = "Ubuntu 24.04 Cloud-Init Template managed by Terraform (Node: ${var.proxmox_nodes[count.index]})"
  tags        = ["template", "ubuntu", "terraform"]
  
  machine     = var.vm_machine_type
  bios        = var.vm_bios
  template    = true # Convert to template after creation

  agent {
    enabled = true
  }

  cpu {
    cores = 2
    type  = "host"
  }

  memory {
    dedicated = 2048
  }

  disk {
    datastore_id = var.vm_disk_datastore
    file_id      = var.vm_cloud_image
    interface    = "virtio0"
    size         = 8 # Base size, can be expanded in clones
    iothread     = true
    discard      = "on"
  }

  network_device {
    bridge = var.network_bridge
  }

  operating_system {
    type = "l26"
  }

  initialization {
    ip_config {
      ipv4 {
        address = "dhcp" # Template doesn't need static IP
      }
    }
  }

  # Timeouts
  timeout_clone    = var.timeout_clone
  timeout_create   = var.timeout_create
  timeout_stop_vm  = var.timeout_stop_vm
  timeout_start_vm = var.timeout_start_vm
}
