#!/bin/bash

# Script de actualización del servidor Minecraft

set -e

echo "================================"
echo "  Actualizador de Servidor"
echo "================================"
echo ""

MINECRAFT_DIR="/opt/minecraft"
BACKUP_DIR="${MINECRAFT_DIR}/backups"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)

# Crear backup antes de actualizar
echo "Creando backup antes de actualización..."
mkdir -p ${BACKUP_DIR}
tar -czf ${BACKUP_DIR}/minecraft_backup_before_update_${TIMESTAMP}.tar.gz \
    -C ${MINECRAFT_DIR} world/ config/ mods/ properties/ \
    --exclude='*.tmp'

if [ $? -eq 0 ]; then
    echo "✓ Backup creado exitosamente"
else
    echo "✗ Error al crear backup"
    exit 1
fi

echo ""
echo "Opciones disponibles:"
echo "1) Actualizar mods desde CurseForge"
echo "2) Actualizar servidor Forge"
echo "3) Actualizar configuraciones"
echo "4) Limpiar logs antiguos"
echo ""

read -p "Selecciona opción (1-4): " option

case $option in
    1)
        echo "Nota: Debes descargar mods manualmente de CurseForge"
        echo "Colocar archivos .jar en: ${MINECRAFT_DIR}/mods/"
        ;;
    2)
        echo "Para actualizar Forge:"
        echo "1. Descargar el nuevo instalador"
        echo "2. Ejecutar: java -jar forge-installer.jar nogui --installServer"
        echo "3. Colocar el nuevo JAR en el directorio"
        ;;
    3)
        echo "Para actualizar configuraciones:"
        echo "1. Editar ${MINECRAFT_DIR}/server.properties"
        echo "2. Ver cambios en mods individuales en config/"
        ;;
    4)
        echo "Limpiando logs antiguos..."
        find ${MINECRAFT_DIR}/logs -name "*.log.*" -mtime +30 -delete
        echo "✓ Logs antiguos eliminados"
        ;;
    *)
        echo "Opción inválida"
        exit 1
        ;;
esac

echo ""
echo "================================"
echo "  Proceso completado"
echo "================================"
echo ""
echo "Recuerda:"
echo "1. Hacer backup regularmente"
echo "2. Probar cambios en servidor de prueba primero"
echo "3. Revisar logs después de actualizar"
echo ""
