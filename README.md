# 🏠 Homelab Infrastructure

Infrastructure-as-Code for a self-hosted Kubernetes cluster on Proxmox VE.

## Structure

```
homelab/
├── terraform/    # Proxmox VM provisioning
└── ansible/      # Kubernetes cluster configuration
```

## Stack

- **Hypervisor**: Proxmox VE
- **IaC**: Terraform (provider: bpg/proxmox)
- **Config Management**: Ansible
- **Orchestration**: Kubernetes (kubeadm)

## Usage

### 1. Provision VMs with Terraform

```bash
cd terraform
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars with your values
terraform init
terraform plan
terraform apply
```

### 2. Configure Kubernetes with Ansible

```bash
cd ansible
ansible-playbook -i hosts setup_k8s_full.yml
```

## Notes

- Copy `terraform/terraform.tfvars.example` to `terraform.tfvars` and fill in your values.
- SSH keys and kubeconfig files are excluded from version control.
