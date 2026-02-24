#!/bin/bash
# Migration pre-check script for new Proxmox cluster
# Verifies connectivity and configuration before deployment

set -e

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}=========================================="
echo "🔍 Verificación Pre-Migración"
echo "==========================================${NC}"
echo ""

# Configuration
PROXMOX_IP="192.168.8.5"
PROXMOX_PORT="8006"
NEW_NETWORK="192.168.8"
GATEWAY="192.168.8.1"

# Check 1: Network connectivity
echo -e "${YELLOW}[1/6] Verificando conectividad de red...${NC}"
if ping -c 2 -W 2 ${PROXMOX_IP} &> /dev/null; then
    echo -e "${GREEN}✅ Proxmox ${PROXMOX_IP} es accesible${NC}"
else
    echo -e "${RED}❌ No se puede alcanzar Proxmox ${PROXMOX_IP}${NC}"
    echo "  Verifica que estás en la red 192.168.8.0/24"
    exit 1
fi

# Check 2: Proxmox API port
echo ""
echo -e "${YELLOW}[2/6] Verificando puerto API de Proxmox (${PROXMOX_PORT})...${NC}"
if timeout 3 bash -c "echo > /dev/tcp/${PROXMOX_IP}/${PROXMOX_PORT}" 2>/dev/null; then
    echo -e "${GREEN}✅ Puerto ${PROXMOX_PORT} está abierto${NC}"
else
    echo -e "${RED}❌ Puerto ${PROXMOX_PORT} no responde${NC}"
    exit 1
fi

# Check 3: Check if API token is configured
echo ""
echo -e "${YELLOW}[3/6] Verificando configuración del token API...${NC}"
if grep -q "YOUR-NEW-API-TOKEN-HERE" terraform.tfvars; then
    echo -e "${RED}❌ Token de API NO configurado${NC}"
    echo ""
    echo -e "${YELLOW}⚠️  ACCIÓN REQUERIDA:${NC}"
    echo "   1. Conectar al Proxmox: ssh root@${PROXMOX_IP}"
    echo "   2. Crear token: pveum user token add root@pam terraform -privsep 0"
    echo "   3. Actualizar terraform.tfvars con el token"
    echo ""
    read -p "¿Ya has configurado el token? (yes/no): " -r
    if [[ ! $REPLY =~ ^[Yy](es)?$ ]]; then
        exit 1
    fi
else
    echo -e "${GREEN}✅ Token de API configurado en terraform.tfvars${NC}"
fi

# Check 4: SSH key exists
echo ""
echo -e "${YELLOW}[4/6] Verificando clave SSH...${NC}"
if [ -f "/home/user/.ssh/id_rsa.pub" ]; then
    echo -e "${GREEN}✅ Clave SSH existe${NC}"
    echo "   $(head -c 50 /home/user/.ssh/id_rsa.pub)..."
else
    echo -e "${RED}❌ Clave SSH no encontrada${NC}"
    exit 1
fi

# Check 5: Terraform configuration validation
echo ""
echo -e "${YELLOW}[5/6] Validando configuración de Terraform...${NC}"
if terraform validate &> /dev/null; then
    echo -e "${GREEN}✅ Configuración válida${NC}"
else
    echo -e "${RED}❌ Errores en configuración de Terraform${NC}"
    terraform validate
    exit 1
fi

# Check 6: Show configuration summary
echo ""
echo -e "${YELLOW}[6/6] Resumen de configuración:${NC}"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo -e "  Proxmox Endpoint: ${BLUE}https://${PROXMOX_IP}:${PROXMOX_PORT}/${NC}"
echo -e "  Red: ${BLUE}${NEW_NETWORK}.0/24${NC}"
echo -e "  Gateway: ${BLUE}${GATEWAY}${NC}"
echo -e "  Nodos Proxmox:"
echo -e "    - ${BLUE}daemon-001${NC}"
echo -e "    - ${BLUE}daemon-010${NC}"
echo -e "    - ${BLUE}daemon-011${NC}"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Check 7: Ask about cloud image
echo ""
echo -e "${YELLOW}⚠️  Verificación Manual Requerida:${NC}"
echo "¿Has verificado que la cloud image Debian existe en Proxmox?"
echo "  Ruta esperada: local:iso/debian-13-nocloud-amd64-20260129-2372.qcow2"
echo ""
echo "Para verificar, ejecuta en Proxmox:"
echo "  ssh root@${PROXMOX_IP}"
echo "  ls -lh /var/lib/vz/template/iso/ | grep debian"
echo ""
read -p "¿La imagen existe en Proxmox? (yes/no): " -r
if [[ ! $REPLY =~ ^[Yy](es)?$ ]]; then
    echo ""
    echo -e "${YELLOW}Por favor, descarga la imagen primero:${NC}"
    echo "  ssh root@${PROXMOX_IP}"
    echo "  cd /var/lib/vz/template/iso/"
    echo "  wget https://cloud.debian.org/images/cloud/trixie/latest/debian-13-nocloud-amd64.qcow2"
    exit 1
fi

# All checks passed
echo ""
echo -e "${GREEN}=========================================="
echo "✅ Todos los prerrequisitos verificados"
echo "==========================================${NC}"
echo ""
echo -e "${BLUE}Siguiente paso:${NC}"
echo "  1. Generar plan: terraform plan -out=tfplan"
echo "  2. Revisar plan: terraform show tfplan"
echo "  3. Aplicar: ./deploy.sh o terraform apply tfplan"
echo ""

# Offer to generate plan
read -p "¿Deseas generar el plan ahora? (yes/no): " -r
if [[ $REPLY =~ ^[Yy](es)?$ ]]; then
    echo ""
    echo -e "${YELLOW}Generando plan de Terraform...${NC}"
    rm -f tfplan
    terraform plan -out=tfplan
    
    echo ""
    echo -e "${GREEN}✅ Plan generado exitosamente!${NC}"
    echo ""
    echo "Para aplicar, ejecuta:"
    echo "  ./deploy.sh"
    echo ""
fi
