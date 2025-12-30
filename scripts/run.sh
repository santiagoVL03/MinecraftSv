#!/bin/bash

# Script para iniciar el servidor Minecraft con Forge

# Configuración de memoria (ajustar según tu VM)
XMX=6G  # Máximo - cambiar según RAM disponible
XMS=4G  # Mínimo - cambiar según RAM disponible

echo "=========================================="
echo "  Iniciando Servidor Minecraft - Forge"
echo "=========================================="
echo "Memoria: ${XMS} a ${XMX}"
echo "Versión: Java $(java -version 2>&1 | head -1)"
echo "Fecha: $(date)"
echo "=========================================="
echo ""

# Parámetros JVM optimizados para G1GC
JAVA_OPTS="-Xmx${XMX} -Xms${XMS} \
  -XX:+UseG1GC \
  -XX:MaxGCPauseMillis=200 \
  -XX:+UnlinkSymbolsOnFailure \
  -XX:G1NewCollectionHeuristicPercent=30 \
  -XX:G1ReservePercent=20 \
  -XX:InitiatingHeapOccupancyPercent=35 \
  -XX:+DisableExplicitGC \
  -Dlog4j2.formatMsgNoLookups=true"

# Detectar el JAR de servidor
SERVER_JAR=$(ls forge-*.jar 2>/dev/null | head -1)

if [ -z "$SERVER_JAR" ]; then
    echo "Error: No se encontró el servidor JAR de Forge"
    echo "Por favor, ejecuta el instalador primero: bash install.sh"
    exit 1
fi

echo "JAR del servidor: ${SERVER_JAR}"
echo ""

# Iniciar el servidor
java ${JAVA_OPTS} -nogui -jar ${SERVER_JAR}
