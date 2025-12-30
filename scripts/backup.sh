#!/bin/bash

# Script para realizar backup del servidor Minecraft

BACKUP_DIR="./backups"
WORLD_DIR="./world"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
BACKUP_FILE="${BACKUP_DIR}/minecraft_backup_${TIMESTAMP}.tar.gz"

# Crear directorio de backups si no existe
mkdir -p ${BACKUP_DIR}

echo "================================"
echo "  Iniciando Backup"
echo "================================"
echo "Timestamp: ${TIMESTAMP}"
echo "Destino: ${BACKUP_FILE}"
echo ""

if [ ! -d "${WORLD_DIR}" ]; then
    echo "Error: Directorio del mundo no encontrado: ${WORLD_DIR}"
    exit 1
fi

# Crear backup
echo "Comprimiendo mundo..."
tar -czf ${BACKUP_FILE} ${WORLD_DIR}/ --exclude='*.tmp'

if [ $? -eq 0 ]; then
    SIZE=$(du -h ${BACKUP_FILE} | cut -f1)
    echo "✓ Backup completado exitosamente"
    echo "Tamaño: ${SIZE}"
    
    # Limpiar backups antiguos (mantener últimos 5)
    echo ""
    echo "Limpiando backups antiguos..."
    ls -t ${BACKUP_DIR}/minecraft_backup_*.tar.gz 2>/dev/null | tail -n +6 | xargs -r rm
    echo "✓ Limpieza completada"
else
    echo "✗ Error al crear el backup"
    exit 1
fi

echo ""
echo "================================"
echo "  Backup Completado"
echo "================================"
