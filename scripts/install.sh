#!/bin/bash

# Script de instalación de Servidor Minecraft con Forge
# Para Oracle Cloud VM (Ubuntu 20.04+)

set -e

echo "================================"
echo "Instalador de Servidor Minecraft"
echo "================================"
echo ""

# Colores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Verificar si se ejecuta como root
if [[ $EUID -ne 0 ]]; then
   echo -e "${RED}Este script debe ejecutarse como root${NC}"
   exit 1
fi

# Variables
MINECRAFT_DIR="/opt/minecraft"
MINECRAFT_VERSION="1.20.1"
FORGE_VERSION="47.2.0"
JAVA_VERSION="17"

echo -e "${YELLOW}Paso 1: Actualizar sistema${NC}"
apt update
apt upgrade -y

echo -e "${YELLOW}Paso 2: Instalar Java${NC}"
apt install -y openjdk-${JAVA_VERSION}-jre-headless openjdk-${JAVA_VERSION}-jdk-headless

# Verificar Java
JAVA_CHECK=$(java -version 2>&1 | grep "openjdk version")
echo -e "${GREEN}Java instalado: $JAVA_CHECK${NC}"

echo -e "${YELLOW}Paso 3: Crear directorio de Minecraft${NC}"
mkdir -p ${MINECRAFT_DIR}/mods
mkdir -p ${MINECRAFT_DIR}/config
mkdir -p ${MINECRAFT_DIR}/world
mkdir -p ${MINECRAFT_DIR}/logs
cd ${MINECRAFT_DIR}

echo -e "${YELLOW}Paso 4: Descargar Forge Installer${NC}"
FORGE_URL="https://maven.minecraftforge.net/net/minecraftforge/forge/${MINECRAFT_VERSION}-${FORGE_VERSION}/forge-${MINECRAFT_VERSION}-${FORGE_VERSION}-installer.jar"

wget -q ${FORGE_URL}
if [ ! -f "forge-${MINECRAFT_VERSION}-${FORGE_VERSION}-installer.jar" ]; then
    echo -e "${RED}Error: No se pudo descargar Forge${NC}"
    exit 1
fi

echo -e "${YELLOW}Paso 5: Instalar Forge${NC}"
java -jar forge-${MINECRAFT_VERSION}-${FORGE_VERSION}-installer.jar nogui --installServer

# Limpiar instalador
rm forge-${MINECRAFT_VERSION}-${FORGE_VERSION}-installer.jar

echo -e "${YELLOW}Paso 6: Crear archivos de configuración${NC}"

# Crear eula.txt
cat > eula.txt << 'EOF'
#By changing the setting below to TRUE you are indicating your agreement to our EULA (https://account.mojang.com/documents/minecraft_eula).
#You also agree that tagging public servers with version numbers is a community standard that helps players identify servers compatible with their Minecraft client, and that this standard is self-enforced by the community.
#Sun Dec 29 00:00:00 UTC 2025
eula=true
EOF

echo -e "${GREEN}eula.txt creado${NC}"

# Crear server.properties optimizado
cat > server.properties << 'EOF'
#Minecraft server properties
#Sun Dec 29 00:00:00 UTC 2025
allow-flight=false
allow-nether=true
broadcast-console-to-ops=true
broadcast-rcon-to-ops=true
default-game-mode=survival
difficulty=2
enable-command-block=false
enable-jmx-monitoring=false
enable-query=false
enable-rcon=false
enforce-secure-profile=true
enforce-whitelist=false
entity-broadcast-range-percentage=100
force-gamemode=false
function-permission-level=2
gamemode=survival
generate-structures=true
hardcore=false
hide-online-players=false
level-name=world
level-seed=
level-type=minecraft\:normal
log-ips=true
max-build-height=319
max-chained-neighbor-updates=1000000
max-players=20
max-tick-time=60000
motd=Servidor Minecraft con Mods
network-compression-threshold=256
online-mode=true
op-permission-level=4
player-idle-timeout=0
prevent-proxy-connections=false
pvp=true
query.port=25565
rate-limit=0
rcon.password=
rcon.port=25575
rcon.enable=false
region-file-compression=deflate
require-resource-pack=false
resource-pack=
resource-pack-prompt=
resource-pack-sha1=
seed=
server-ip=0.0.0.0
server-port=25565
simulation-distance=12
spawn-animals=true
spawn-monsters=true
spawn-npcs=true
spawn-protection=0
sync-chunk-writes=true
text-filtering-config=
use-native-transport=true
view-distance=10
white-list=false
EOF

echo -e "${GREEN}server.properties creado${NC}"

echo -e "${YELLOW}Paso 7: Crear script de inicio${NC}"
cat > run.sh << 'EOF'
#!/bin/bash

# Script para iniciar el servidor Minecraft con Forge

# Configuración de memoria (ajustar según tu VM)
XMX=6G  # Máximo
XMS=4G  # Mínimo

# Parámetros JVM optimizados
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
    exit 1
fi

echo "Iniciando servidor: $SERVER_JAR"
java ${JAVA_OPTS} -nogui -jar ${SERVER_JAR}
EOF

chmod +x run.sh
echo -e "${GREEN}run.sh creado y marcado como ejecutable${NC}"

echo -e "${YELLOW}Paso 8: Crear usuario de sistema para Minecraft${NC}"
if ! id -u minecraft > /dev/null 2>&1; then
    useradd -r -s /bin/bash minecraft
    echo -e "${GREEN}Usuario 'minecraft' creado${NC}"
fi

# Ajustar permisos
chown -R minecraft:minecraft ${MINECRAFT_DIR}
chmod -R 755 ${MINECRAFT_DIR}

echo ""
echo -e "${GREEN}================================${NC}"
echo -e "${GREEN}¡Instalación completada!${NC}"
echo -e "${GREEN}================================${NC}"
echo ""
echo "Próximos pasos:"
echo "1. Cambiar a directorio: cd ${MINECRAFT_DIR}"
echo "2. Primera ejecución: sudo -u minecraft ./run.sh"
echo "3. Esperar a que se genere el mundo (puede tomar varios minutos)"
echo "4. Escribir 'stop' en la consola para detener el servidor"
echo "5. Agregar mods a la carpeta 'mods/'"
echo "6. Reiniciar el servidor con: sudo -u minecraft ./run.sh"
echo ""
echo "Acceso remoto (SSH):"
echo "ssh -i <tu_clave> ubuntu@<IP_DE_TU_VM>"
echo ""
echo "Puertos a abrir en Oracle Cloud:"
echo "- 25565/TCP (Minecraft)"
echo ""
