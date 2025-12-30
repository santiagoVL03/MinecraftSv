#!/bin/bash

# Script para generar estructura de directorios del servidor
# Ejecutar en la VM después de instalar

echo "================================"
echo "  Creador de Estructura"
echo "================================"
echo ""

MINECRAFT_DIR="/opt/minecraft"

# Directorios a crear
directories=(
    "${MINECRAFT_DIR}"
    "${MINECRAFT_DIR}/mods"
    "${MINECRAFT_DIR}/config"
    "${MINECRAFT_DIR}/world"
    "${MINECRAFT_DIR}/logs"
    "${MINECRAFT_DIR}/backups"
    "${MINECRAFT_DIR}/scripts"
)

echo "Creando estructura de directorios..."
echo ""

for dir in "${directories[@]}"; do
    if [ ! -d "$dir" ]; then
        echo "Creando: $dir"
        sudo mkdir -p "$dir"
        sudo chown minecraft:minecraft "$dir"
        sudo chmod 755 "$dir"
    else
        echo "✓ Ya existe: $dir"
    fi
done

echo ""
echo "Directorios creados/verificados:"
echo ""
tree -L 2 ${MINECRAFT_DIR} || ls -lR ${MINECRAFT_DIR}
echo ""
echo "================================"
echo "  ¡Completado!"
echo "================================"
