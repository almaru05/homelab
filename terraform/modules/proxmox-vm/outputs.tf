output "vm_id" {
  description = "ID de la VM"
  value       = proxmox_virtual_environment_vm.vm.id
}

output "vm_name" {
  description = "Nombre de la VM"
  value       = proxmox_virtual_environment_vm.vm.name
}

output "vm_node" {
  description = "Nodo donde está la VM"
  value       = proxmox_virtual_environment_vm.vm.node_name
}

output "vm_ip" {
  description = "Dirección IP de la VM (sin máscara)"
  value       = split("/", var.ip_address)[0]
}

output "vm_full_ip" {
  description = "Dirección IP de la VM con máscara"
  value       = var.ip_address
}
