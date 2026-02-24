# ============================================================================
# Kubernetes Master Nodes
# ============================================================================

module "k8s_masters" {
  source   = "./modules/proxmox-vm"
  for_each = local.k8s_master_vms
  depends_on = [proxmox_virtual_environment_vm.ubuntu_template]

  # VM Identification
  vm_name   = each.value.name
  node_name = each.value.node_name
  vm_id     = each.value.vm_id

  # Hardware Configuration
  machine_type = var.vm_machine_type
  bios_type    = var.vm_bios
  stop_on_destroy = var.stop_on_destroy
  cpu_cores    = each.value.cpu_cores
  memory_mb    = each.value.memory_mb

  # Disk Configuration
  disk_datastore = var.vm_disk_datastore
  clone_from_vm_id = each.value.clone_id
  disk_size_gb   = each.value.disk_size
  keyboard_layout = var.vm_keyboard_layout

  # Network Configuration
  network_bridge = var.network_bridge
  ip_address     = each.value.ip_address
  gateway        = var.network_gateway

  # User Configuration
  vm_user         = var.vm_user
  vm_password     = var.vm_password
  ssh_public_keys = [file(var.ssh_public_key_path)]

  # Tags
  tags = ["kubernetes", "k8s-master", "control-plane", "terraform"]

  # Timeouts
  timeout_clone    = var.timeout_clone
  timeout_create   = var.timeout_create
  timeout_stop_vm  = var.timeout_stop_vm
  timeout_start_vm = var.timeout_start_vm
}
