locals {
  # Etiquetas comunes para todas las VMs
  common_tags = {
    managed_by = "terraform"
    project    = "homelab"
    created_at = timestamp()
  }

  # Configuración de VMs HAProxy
  haproxy_vms = {
    for i in range(var.haproxy_count) : i => {
      name       = "haproxy-${i + 1}"
      node_name  = var.proxmox_nodes[i % length(var.proxmox_nodes)]
      vm_id      = var.haproxy_vm_id_start + i
      ip_address = "${var.network_subnet}.${var.haproxy_ip_start + i}/24"
      cpu_cores  = var.haproxy_cpu_cores
      memory_mb  = var.haproxy_memory_mb
      disk_size  = var.haproxy_disk_size_gb
      role       = "loadbalancer"
      clone_id   = var.template_vm_id + (i % length(var.proxmox_nodes))
    }
  }

  # Configuración de VMs Monitoring
  monitoring_vms = {
    for i in range(var.monitoring_count) : i => {
      name       = "monitoring-${i + 1}"
      node_name  = var.proxmox_nodes[(i + var.haproxy_count) % length(var.proxmox_nodes)]
      vm_id      = var.monitoring_vm_id_start + i
      ip_address = "${var.network_subnet}.${var.monitoring_ip_start + i}/24"
      cpu_cores  = var.monitoring_cpu_cores
      memory_mb  = var.monitoring_memory_mb
      disk_size  = var.monitoring_disk_size_gb
      role       = "monitoring"
      clone_id   = var.template_vm_id + ((i + var.haproxy_count) % length(var.proxmox_nodes))
    }
  }

  # Configuración de VMs Kubernetes Masters
  k8s_master_vms = {
    for i in range(var.k8s_master_count) : i => {
      name       = "kubernetes-master-${i + 1}"
      # Empezamos después de HAProxy y Monitoring para distribuir
      node_name  = var.proxmox_nodes[(i + var.haproxy_count + var.monitoring_count) % length(var.proxmox_nodes)]
      vm_id      = var.k8s_master_vm_id_start + i
      ip_address = "${var.network_subnet}.${var.k8s_master_ip_start + i}/24"
      cpu_cores  = var.k8s_master_cpu_cores
      memory_mb  = var.k8s_master_memory_mb
      disk_size  = var.k8s_master_disk_size_gb
      role       = "k8s-master"
      clone_id   = var.template_vm_id + ((i + var.haproxy_count + var.monitoring_count) % length(var.proxmox_nodes))
    }
  }

  # Configuración de VMs Kubernetes Workers
  k8s_worker_vms = {
    for i in range(var.k8s_worker_count) : i => {
      name       = "kubernetes-worker-${i + 1}"
      # Continuamos la secuencia después de los masters
      node_name  = var.proxmox_nodes[(i + var.haproxy_count + var.monitoring_count + var.k8s_master_count) % length(var.proxmox_nodes)]
      vm_id      = var.k8s_worker_vm_id_start + i
      ip_address = "${var.network_subnet}.${var.k8s_worker_ip_start + i}/24"
      cpu_cores  = var.k8s_worker_cpu_cores
      memory_mb  = var.k8s_worker_memory_mb
      disk_size  = var.k8s_worker_disk_size_gb
      role       = "k8s-worker"
      clone_id   = var.template_vm_id + ((i + var.haproxy_count + var.monitoring_count + var.k8s_master_count) % length(var.proxmox_nodes))
    }
  }
}
