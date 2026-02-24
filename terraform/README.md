# Infraestructura Homelab con Terraform + Proxmox

Este proyecto gestiona la infraestructura completa del homelab usando Terraform y Proxmox VE, incluyendo:
- **2x HAProxy** - Load balancers con alta disponibilidad
- **1x Monitoring** - Stack de monitorización (Prometheus + Grafana)
- **3x Kubernetes Masters** - Nodos de control del cluster K8s
- **3x Kubernetes Workers** - Nodos de trabajo del cluster K8s

## 📋 Tabla de Contenidos

- [Requisitos](#requisitos)
- [Estructura del Proyecto](#estructura-del-proyecto)
- [Configuración Inicial](#configuración-inicial)
- [Uso](#uso)
- [Personalización](#personalización)
- [Outputs](#outputs)
- [Mejores Prácticas](#mejores-prácticas)
- [Troubleshooting](#troubleshooting)

## 🔧 Requisitos

### Software Necesario
- **Terraform** >= 1.5.0
- **Proxmox VE** >= 7.0
- **SSH Key** configurada en `~/.ssh/id_rsa.pub`

### Proxmox Setup
1. **API Token**: Crear token de API en Proxmox
   ```bash
   pveum user token add root@pam terraform -privsep 0
   ```

2. **Cloud Image**: Descargar imagen Ubuntu Cloud
   ```bash
   wget https://cloud-images.ubuntu.com/jammy/current/jammy-server-cloudimg-amd64.img
   # Copiar a Proxmox storage
   ```

3. **Recursos**: Asegurar recursos suficientes
   - CPU: ~32 cores disponibles
   - RAM: ~20GB disponibles
   - Storage: ~150GB disponibles

## 📁 Estructura del Proyecto

```
terraform/
├── .gitignore                    # Protección de archivos sensibles
├── README.md                     # Esta documentación
├── versions.tf                   # Versiones de Terraform/Providers
├── provider.tf                   # Configuración del provider Proxmox
├── variables.tf                  # Definición de variables
├── locals.tf                     # Variables locales calculadas
├── outputs.tf                    # Outputs de la infraestructura
├── terraform.tfvars.example      # Plantilla de configuración
├── terraform.tfvars             # Valores reales (NO versionado)
│
├── modules/
│   └── proxmox-vm/              # Módulo reutilizable de VMs
│       ├── main.tf              # Lógica del módulo
│       ├── variables.tf         # Variables del módulo
│       └── outputs.tf           # Outputs del módulo
│
├── environments/
│   ├── haproxy.tf               # Configuración HAProxy
│   ├── monitoring.tf            # Configuración Monitoring
│   ├── kubernetes-masters.tf   # Configuración K8s Masters
│   └── kubernetes-workers.tf   # Configuración K8s Workers
│
└── templates/
    └── inventory.tpl            # Template inventario Ansible
```

## ⚙️ Configuración Inicial

### 1. Clonar y Preparar

```bash
cd /media/user/DATOS/HOMELAB/terraform
```

### 2. Configurar Variables

Copia el archivo de ejemplo y actualiza con tus valores:

```bash
cp terraform.tfvars.example terraform.tfvars
nano terraform.tfvars
```

**Valores CRÍTICOS a actualizar:**
```hcl
proxmox_api_token = "root@pam!terraform=YOUR-ACTUAL-TOKEN"
ssh_password      = "YOUR-PROXMOX-ROOT-PASSWORD"
vm_password       = "YOUR-VM-PASSWORD"
```

### 3. Variables de Entorno (Alternativa Segura)

En lugar de `terraform.tfvars`, puedes usar variables de entorno:

```bash
export TF_VAR_proxmox_api_token="root@pam!terraform=YOUR-TOKEN"
export TF_VAR_ssh_password="YOUR-SSH-PASSWORD"
export TF_VAR_vm_password="YOUR-VM-PASSWORD"
```

## 🚀 Uso

### Inicializar Terraform

```bash
terraform init
```

### Formatear Código

```bash
terraform fmt -recursive
```

### Validar Configuración

```bash
terraform validate
```

### Previsualizar Cambios

```bash
terraform plan
```

### Aplicar Infraestructura

```bash
terraform apply
```

### Destruir Infraestructura

```bash
terraform destroy
```

## 🎨 Personalización

### Modificar Número de Nodos

Edita `terraform.tfvars`:

```hcl
# Cambiar de 2 a 3 HAProxy
haproxy_count = 3

# Cambiar de 3 a 5 Workers
k8s_worker_count = 5
```

### Ajustar Recursos de VMs

```hcl
# Dar más recursos a los masters
k8s_master_cpu_cores    = 8
k8s_master_memory_mb    = 8192
k8s_master_disk_size_gb = 32
```

### Cambiar Rango de IPs

```hcl
network_subnet        = "192.168.10"
haproxy_ip_start     = 10  # IPs: 192.168.10.10-11
monitoring_ip_start  = 20  # IPs: 192.168.10.20
k8s_master_ip_start  = 30  # IPs: 192.168.10.30-32
k8s_worker_ip_start  = 40  # IPs: 192.168.10.40-42
```

## 📊 Outputs

Después de `terraform apply`, obtendrás:

```bash
# Ver todos los outputs
terraform output

# Ver IPs de HAProxy
terraform output haproxy_ips

# Generar inventario Ansible
terraform output -raw ansible_inventory > inventory.ini
```

### Outputs Disponibles

| Output | Descripción |
|--------|-------------|
| `haproxy_ips` | Lista de IPs de HAProxy |
| `monitoring_ip` | IP del servidor de monitoring |
| `k8s_master_ips` | Lista de IPs de masters K8s |
| `k8s_worker_ips` | Lista de IPs de workers K8s |
| `all_vms_summary` | Resumen completo de todas las VMs |
| `ansible_inventory` | Inventario formateado para Ansible |

## 🔐 Mejores Prácticas

### Seguridad

1. **NUNCA** commitear `terraform.tfvars` (ya está en `.gitignore`)
2. Usar variables de entorno para secretos en CI/CD
3. Considerar usar HashiCorp Vault para secretos
4. Rotar API tokens regularmente

### Workflow

```bash
# 1. Revisar cambios
terraform plan -out=tfplan

# 2. Revisar el plan guardado
terraform show tfplan

# 3. Aplicar solo si todo es correcto
terraform apply tfplan
```

### Estado Remoto (Producción)

Para equipos o producción, usar backend remoto:

```hcl
# En versions.tf
terraform {
  backend "s3" {
    bucket = "my-terraform-state"
    key    = "homelab/terraform.tfstate"
    region = "us-east-1"
  }
}
```

## 🔍 Troubleshooting

### Error: API Token Inválido

```
Error: error creating API client: error retrieving ticket: API error invalidToken
```

**Solución**: Verificar que el token en `terraform.tfvars` es correcto.

### Error: Cloud Image No Encontrada

```
Error: file_id not found
```

**Solución**: 
1. Verificar que la imagen existe: `ls /var/lib/vz/template/iso/`
2. Actualizar `vm_cloud_image` en `terraform.tfvars`

### Error: IPs Duplicadas

**Solución**: Revisar que los rangos de IPs no se solapen:
- HAProxy: 200-201
- Monitoring: 203
- Masters: 205-207
- Workers: 215-217

### VMs No Arrancan

**Diagnóstico**:
```bash
# Verificar logs en Proxmox
tail -f /var/log/pve/tasks/active

# Verificar recursos disponibles
pvesh get /nodes/pv1/status
```

## 📝 Notas Adicionales

### IP Allocation Map

| Servicio | Rango IPs | VM IDs |
|----------|-----------|--------|
| HAProxy | 192.168.1.200-201 | 200-201 |
| Monitoring | 192.168.1.203 | 203 |
| K8s Masters | 192.168.1.205-207 | 205-207 |
| K8s Workers | 192.168.1.215-217 | 215-217 |

### Distribución de Nodos

Las VMs se distribuyen automáticamente entre `pv1` y `pv2` para alta disponibilidad:
- HAProxy: alterna entre nodos
- Masters: alterna entre nodos
- Workers: alterna entre nodos (inverso a masters)

### Próximos Pasos

Después de desplegar la infraestructura:

1. **Configurar HAProxy** con Ansible
2. **Inicializar Cluster Kubernetes** (`kubeadm init`)
3. **Configurar Monitoring** (Prometheus + Grafana)
4. **Implementar GitOps** (ArgoCD/Flux)

## 📚 Referencias

- [Proxmox Provider Documentation](https://registry.terraform.io/providers/bpg/proxmox/latest/docs)
- [Terraform Best Practices](https://www.terraform-best-practices.com/)
- [Kubernetes Documentation](https://kubernetes.io/docs/)

---

**Autor**: DevOps Team  
**Última Actualización**: 2026-01-31  
**Versión**: 2.0.0
