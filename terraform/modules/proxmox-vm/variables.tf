# ============================================================================
# VM Identification
# ============================================================================

variable "vm_name" {
  description = "Nombre de la VM"
  type        = string
}

variable "node_name" {
  description = "Nodo Proxmox donde crear la VM"
  type        = string
}

variable "vm_id" {
  description = "ID único de la VM en Proxmox"
  type        = number
}

# ============================================================================
# VM Hardware Configuration
# ============================================================================

variable "machine_type" {
  description = "Tipo de máquina"
  type        = string
  default     = "q35"
}

variable "bios_type" {
  description = "Tipo de BIOS"
  type        = string
  default     = "seabios"
}

variable "cpu_cores" {
  description = "Número de cores de CPU"
  type        = number
  default     = 2
}

variable "cpu_sockets" {
  description = "Número de sockets de CPU"
  type        = number
  default     = 1
}

variable "cpu_type" {
  description = "Tipo de CPU"
  type        = string
  default     = "host"
}

variable "memory_mb" {
  description = "Memoria RAM en MB"
  type        = number
  default     = 1024
}

# ============================================================================
# Disk Configuration
# ============================================================================

variable "disk_datastore" {
  description = "Datastore para el disco"
  type        = string
  default     = "local-lvm"
}

variable "cloud_image_id" {
  description = "ID de la imagen cloud"
  type        = string
  default     = null
}

variable "disk_interface" {
  description = "Interface del disco"
  type        = string
  default     = "virtio0"
}

variable "disk_size_gb" {
  description = "Tamaño del disco en GB"
  type        = number
  default     = 16
}

variable "disk_iothread" {
  description = "Habilitar iothread"
  type        = bool
  default     = true
}

variable "disk_discard" {
  description = "Habilitar discard"
  type        = string
  default     = "on"
}

variable "disk_format" {
  description = "Formato del disco"
  type        = string
  default     = "raw"
}

# ============================================================================
# Network Configuration
# ============================================================================

variable "network_bridge" {
  description = "Bridge de red"
  type        = string
  default     = "vmbr0"
}

variable "network_model" {
  description = "Modelo de tarjeta de red"
  type        = string
  default     = "virtio"
}

variable "ip_address" {
  description = "Dirección IP con máscara (ej: 192.168.1.100/24)"
  type        = string
}

variable "gateway" {
  description = "Gateway de red"
  type        = string
}

# ============================================================================
# User Configuration
# ============================================================================

variable "vm_user" {
  description = "Usuario de la VM"
  type        = string
}

variable "vm_password" {
  description = "Contraseña del usuario"
  type        = string
  sensitive   = true
}

variable "ssh_public_keys" {
  description = "Lista de claves públicas SSH"
  type        = list(string)
}

# ============================================================================
# VM Behavior
# ============================================================================

variable "stop_on_destroy" {
  description = "Detener VM al destruir en lugar de eliminar"
  type        = bool
  default     = true
}

variable "keyboard_layout" {
  description = "Distribución del teclado"
  type        = string
  default     = "es"
}

variable "tags" {
  description = "Tags para la VM"
  type        = list(string)
  default     = []
}

variable "clone_from_vm_id" {
  description = "ID de la VM plantilla para clonar (Linked Clone)"
  type        = number
  default     = null
}

# ============================================================================
# Timeouts Configuration (in seconds)
# ============================================================================

variable "timeout_clone" {
  description = "Timeout for cloning VMs"
  type        = number
  default     = 1800
}

variable "timeout_create" {
  description = "Timeout for creating VMs"
  type        = number
  default     = 1800
}

variable "timeout_stop_vm" {
  description = "Timeout for stopping VMs"
  type        = number
  default     = 300
}

variable "timeout_start_vm" {
  description = "Timeout for starting VMs"
  type        = number
  default     = 600
}
