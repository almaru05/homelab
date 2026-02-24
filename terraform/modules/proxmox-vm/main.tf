terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.73.1"
    }
  }
}

resource "proxmox_virtual_environment_vm" "vm" {
  name            = var.vm_name
  node_name       = var.node_name
  vm_id           = var.vm_id
  machine         = var.machine_type
  bios            = var.bios_type
  stop_on_destroy = var.stop_on_destroy
  keyboard_layout = var.keyboard_layout
  agent {
    enabled = true
  }

  operating_system {
    type = "l26"
  }

  initialization {
    datastore_id      = var.disk_datastore
    
    user_account {
      username = var.vm_user
      password = var.vm_password
      keys     = var.ssh_public_keys
    }

    ip_config {
      ipv4 {
        address = var.ip_address
        gateway = var.gateway
      }
    }
  }

  network_device {
    model  = var.network_model
    bridge = var.network_bridge
  }

  cpu {
    cores   = var.cpu_cores
    sockets = var.cpu_sockets
    type    = var.cpu_type
  }

  memory {
    dedicated = var.memory_mb
  }

  disk {
    datastore_id = var.disk_datastore
    # Only use file_id (full import) if NOT clonning
    file_id      = var.clone_from_vm_id == null ? var.cloud_image_id : null
    interface    = var.disk_interface
    iothread     = var.disk_iothread
    discard      = var.disk_discard
    size         = var.disk_size_gb
    file_format  = var.disk_format
  }

  dynamic "clone" {
    for_each = var.clone_from_vm_id != null ? [1] : []
    content {
      vm_id = var.clone_from_vm_id
      datastore_id = var.disk_datastore
    }
  }

  tags = var.tags

  # Timeouts
  timeout_clone    = var.timeout_clone
  timeout_create   = var.timeout_create
  timeout_stop_vm  = var.timeout_stop_vm
  timeout_start_vm = var.timeout_start_vm
}
