provider "proxmox" {
  endpoint  = var.proxmox_endpoint
  api_token = var.proxmox_api_token
  insecure  = var.proxmox_insecure

  ssh {
    agent    = var.ssh_agent
    username = var.ssh_username
    password = var.ssh_password
  }
}
