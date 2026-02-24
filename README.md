# 🏠 Infraestructura Homelab 🚧 (En construcción)

Infraestructura como Código (Infrastructure-as-Code) para un clúster de Kubernetes autoalojado en Proxmox VE.

> ⚠️ **Este proyecto está en construcción y puede sufrir cambios frecuentes.**

---

## 📁 Estructura

```
homelab/
├── terraform/    # Aprovisionamiento de máquinas virtuales en Proxmox
└── ansible/      # Configuración del clúster Kubernetes
```

---

## 🧰 Stack tecnológico

* **Hipervisor**: Proxmox VE
* **IaC**: Terraform (provider: bpg/proxmox)
* **Gestión de configuración**: Ansible
* **Orquestación**: Kubernetes (kubeadm)

---

## 🚀 Uso

### 1️⃣ Aprovisionar las VMs con Terraform

```bash
cd terraform
cp terraform.tfvars.example terraform.tfvars
# Edita terraform.tfvars con tus valores
terraform init
terraform plan
terraform apply
```

---

### 2️⃣ Configurar Kubernetes con Ansible

```bash
cd ansible
ansible-playbook -i hosts setup_k8s_full.yml
```

---

## 📝 Notas

* Copia `terraform/terraform.tfvars.example` a `terraform.tfvars` y rellena tus valores.
* Las claves SSH y los archivos kubeconfig están excluidos del control de versiones.
