#!/bin/bash

# Script para monitorear el servidor Minecraft

LOG_FILE="./logs/latest.log"

if [ ! -f "${LOG_FILE}" ]; then
    echo "Error: Archivo de log no encontrado: ${LOG_FILE}"
    echo "¿El servidor está en ejecución?"
    exit 1
fi

echo "================================"
echo "  Monitor del Servidor"
echo "================================"
echo "Mostrando últimas líneas del log..."
echo ""
echo "Presiona Ctrl+C para salir"
echo ""

tail -f ${LOG_FILE}
