# ============================================================================
# HAProxy Outputs
# ============================================================================

output "haproxy_vms" {
  description = "Información de las VMs de HAProxy"
  value = {
    for idx, vm in module.haproxy : idx => {
      id         = vm.vm_id
      name       = vm.vm_name
      ip_address = vm.vm_ip
      node       = vm.vm_node
    }
  }
}

output "haproxy_ips" {
  description = "Lista de IPs de HAProxy"
  value       = [for vm in module.haproxy : vm.vm_ip]
}

# ============================================================================
# Monitoring Outputs
# ============================================================================

output "monitoring_vms" {
  description = "Información de las VMs de Monitoring"
  value = {
    for idx, vm in module.monitoring : idx => {
      id         = vm.vm_id
      name       = vm.vm_name
      ip_address = vm.vm_ip
      node       = vm.vm_node
    }
  }
}

output "monitoring_ip" {
  description = "IP del servidor de Monitoring"
  value       = length(module.monitoring) > 0 ? module.monitoring[0].vm_ip : null
}

# ============================================================================
# Kubernetes Masters Outputs
# ============================================================================

output "k8s_master_vms" {
  description = "Información de los nodos master de Kubernetes"
  value = {
    for idx, vm in module.k8s_masters : idx => {
      id         = vm.vm_id
      name       = vm.vm_name
      ip_address = vm.vm_ip
      node       = vm.vm_node
    }
  }
}

output "k8s_master_ips" {
  description = "Lista de IPs de los masters de Kubernetes"
  value       = [for vm in module.k8s_masters : vm.vm_ip]
}

# ============================================================================
# Kubernetes Workers Outputs
# ============================================================================

output "k8s_worker_vms" {
  description = "Información de los nodos worker de Kubernetes"
  value = {
    for idx, vm in module.k8s_workers : idx => {
      id         = vm.vm_id
      name       = vm.vm_name
      ip_address = vm.vm_ip
      node       = vm.vm_node
    }
  }
}

output "k8s_worker_ips" {
  description = "Lista de IPs de los workers de Kubernetes"
  value       = [for vm in module.k8s_workers : vm.vm_ip]
}

# ============================================================================
# All VMs Summary
# ============================================================================

output "all_vms_summary" {
  description = "Resumen de todas las VMs creadas"
  value = {
    haproxy = {
      count = var.haproxy_count
      ips   = [for vm in module.haproxy : vm.vm_ip]
    }
    monitoring = {
      count = var.monitoring_count
      ips   = [for vm in module.monitoring : vm.vm_ip]
    }
    k8s_masters = {
      count = var.k8s_master_count
      ips   = [for vm in module.k8s_masters : vm.vm_ip]
    }
    k8s_workers = {
      count = var.k8s_worker_count
      ips   = [for vm in module.k8s_workers : vm.vm_ip]
    }
    total_vms = var.haproxy_count + var.monitoring_count + var.k8s_master_count + var.k8s_worker_count
  }
}

# ============================================================================
# Ansible Inventory Format
# ============================================================================

output "ansible_inventory" {
  description = "Inventario en formato para Ansible"
  value = templatefile("${path.module}/templates/inventory.tpl", {
    haproxy_ips    = [for vm in module.haproxy : vm.vm_ip]
    monitoring_ips = [for vm in module.monitoring : vm.vm_ip]
    master_ips     = [for vm in module.k8s_masters : vm.vm_ip]
    worker_ips     = [for vm in module.k8s_workers : vm.vm_ip]
  })
}
