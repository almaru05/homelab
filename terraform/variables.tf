# ============================================================================
# Proxmox Provider Configuration
# ============================================================================

variable "proxmox_endpoint" {
  description = "URL del endpoint de Proxmox API"
  type        = string
  default     = "https://192.168.8.5:8006/"
}

variable "proxmox_api_token" {
  description = "API token para autenticación en Proxmox"
  type        = string
  sensitive   = true
}

variable "proxmox_insecure" {
  description = "Permitir certificados SSL inseguros"
  type        = bool
  default     = true
}

variable "ssh_agent" {
  description = "Usar SSH agent para autenticación"
  type        = bool
  default     = true
}

variable "ssh_username" {
  description = "Usuario SSH para Proxmox"
  type        = string
  default     = "root"
}

variable "ssh_password" {
  description = "Contraseña SSH para Proxmox"
  type        = string
  sensitive   = true
}

# ============================================================================
# Network Configuration
# ============================================================================

variable "network_gateway" {
  description = "Gateway de la red"
  type        = string
  default     = "192.168.8.1"
}

variable "network_subnet" {
  description = "Subnet de la red (sin la máscara)"
  type        = string
  default     = "192.168.8"
}

variable "network_bridge" {
  description = "Bridge de red en Proxmox"
  type        = string
  default     = "vmbr0"
}

# ============================================================================
# VM Default Configuration
# ============================================================================

variable "vm_machine_type" {
  description = "Tipo de máquina para las VMs"
  type        = string
  default     = "q35"
}

variable "vm_bios" {
  description = "Tipo de BIOS para las VMs"
  type        = string
  default     = "seabios"
}

variable "vm_disk_datastore" {
  description = "Datastore para los discos de las VMs"
  type        = string
  default     = "local-lvm"
}

variable "vm_cloud_image" {
  description = "Cloud image a usar para las VMs"
  type        = string
  default     = "local:iso/debian-13-nocloud-amd64-20260129-2372.qcow2"
}

variable "template_vm_id" {
  description = "ID de la VM plantilla para clonar"
  type        = number
  default     = 9000
}

variable "vm_user" {
  description = "Usuario por defecto para las VMs"
  type        = string
  default     = "user"
}

variable "vm_password" {
  description = "Contraseña por defecto para las VMs"
  type        = string
  sensitive   = true
  default     = "1234"
}

variable "vm_keyboard_layout" {
  description = "Distribución del teclado para las VMs"
  type        = string
  default     = "es"
}

variable "ssh_public_key_path" {
  description = "Ruta a la clave pública SSH"
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}

# ============================================================================
# Proxmox Nodes
# ============================================================================

variable "proxmox_nodes" {
  description = "Lista de nodos Proxmox disponibles"
  type        = list(string)
  default     = ["daemon-001", "daemon-010","daemon-011"]
}

# ============================================================================
# HAProxy Configuration
# ============================================================================

variable "haproxy_count" {
  description = "Número de instancias de HAProxy"
  type        = number
  default     = 2
}

variable "haproxy_vm_id_start" {
  description = "ID inicial para VMs de HAProxy"
  type        = number
  default     = 200
}

variable "haproxy_ip_start" {
  description = "IP inicial para HAProxy (último octeto)"
  type        = number
  default     = 200
}

variable "haproxy_cpu_cores" {
  description = "Número de cores de CPU para HAProxy"
  type        = number
  default     = 2
}

variable "haproxy_memory_mb" {
  description = "Memoria RAM en MB para HAProxy"
  type        = number
  default     = 1024
}

variable "haproxy_disk_size_gb" {
  description = "Tamaño del disco en GB para HAProxy"
  type        = number
  default     = 16
}

# ============================================================================
# Monitoring Configuration
# ============================================================================

variable "monitoring_count" {
  description = "Número de instancias de Monitoring"
  type        = number
  default     = 1
}

variable "monitoring_vm_id_start" {
  description = "ID inicial para VMs de Monitoring"
  type        = number
  default     = 203
}

variable "monitoring_ip_start" {
  description = "IP inicial para Monitoring (último octeto)"
  type        = number
  default     = 203
}

variable "monitoring_node" {
  description = "Nodo Proxmox para Monitoring"
  type        = string
  default     = "pv2"
}

variable "monitoring_cpu_cores" {
  description = "Número de cores de CPU para Monitoring"
  type        = number
  default     = 2
}

variable "monitoring_memory_mb" {
  description = "Memoria RAM en MB para Monitoring"
  type        = number
  default     = 1024
}

variable "monitoring_disk_size_gb" {
  description = "Tamaño del disco en GB para Monitoring"
  type        = number
  default     = 16
}

# ============================================================================
# Kubernetes Masters Configuration
# ============================================================================

variable "k8s_master_count" {
  description = "Número de nodos master de Kubernetes"
  type        = number
  default     = 3
}

variable "k8s_master_vm_id_start" {
  description = "ID inicial para VMs de K8s Masters"
  type        = number
  default     = 205
}

variable "k8s_master_ip_start" {
  description = "IP inicial para K8s Masters (último octeto)"
  type        = number
  default     = 205
}

variable "k8s_master_cpu_cores" {
  description = "Número de cores de CPU para K8s Masters"
  type        = number
  default     = 4
}

variable "k8s_master_memory_mb" {
  description = "Memoria RAM en MB para K8s Masters"
  type        = number
  default     = 4096
}

variable "k8s_master_disk_size_gb" {
  description = "Tamaño del disco en GB para K8s Masters"
  type        = number
  default     = 16
}

# ============================================================================
# Kubernetes Workers Configuration
# ============================================================================

variable "k8s_worker_count" {
  description = "Número de nodos worker de Kubernetes"
  type        = number
  default     = 3
}

variable "k8s_worker_vm_id_start" {
  description = "ID inicial para VMs de K8s Workers"
  type        = number
  default     = 215
}

variable "k8s_worker_ip_start" {
  description = "IP inicial para K8s Workers (último octeto)"
  type        = number
  default     = 215
}

variable "k8s_worker_cpu_cores" {
  description = "Número de cores de CPU para K8s Workers"
  type        = number
  default     = 4
}

variable "k8s_worker_memory_mb" {
  description = "Memoria RAM en MB para K8s Workers"
  type        = number
  default     = 4096
}

variable "k8s_worker_disk_size_gb" {
  description = "Tamaño del disco en GB para K8s Workers"
  type        = number
  default     = 16
}

# ============================================================================
# VM Behavior
# ============================================================================

variable "stop_on_destroy" {
  description = "Detener VM al destruir en lugar de eliminar"
  type        = bool
  default     = true
}

# ============================================================================
# Timeouts Configuration (in seconds)
# ============================================================================

variable "timeout_clone" {
  description = "Timeout for cloning VMs"
  type        = number
  default     = 240
}

variable "timeout_create" {
  description = "Timeout for creating VMs"
  type        = number
  default     = 240
}

variable "timeout_stop_vm" {
  description = "Timeout for stopping VMs"
  type        = number
  default     = 240
}

variable "timeout_start_vm" {
  description = "Timeout for starting VMs"
  type        = number
  default     = 240
}
