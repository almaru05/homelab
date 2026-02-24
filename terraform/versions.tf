terraform {
  required_version = ">= 1.5.0"

  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.73.1"
    }
  }

  # Opcional: Configurar backend remoto para almacenar el estado
  # backend "s3" {
  #   bucket = "my-terraform-state"
  #   key    = "homelab/terraform.tfstate"
  #   region = "us-east-1"
  # }
}
