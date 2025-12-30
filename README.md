# Servidor de Minecraft con Mods - Java

Servidor de Minecraft basado en Forge con soporte para mods, optimizado para despliegue en Oracle Cloud VM.

## Requisitos

- Java 17 o superior
- 4GB RAM mínimo (recomendado 8GB+)
- 20GB de espacio en disco
- Linux/Windows Server

## Estructura del Proyecto

```
MinecraftSv/
├── server/              # Archivos del servidor
│   ├── mods/           # Mods del servidor
│   ├── config/         # Configuraciones
│   └── world/          # Mundo del servidor
├── scripts/            # Scripts de inicio
├── docker/             # Configuración Docker (opcional)
├── properties/         # Archivos de propiedades
└── docs/              # Documentación
```

## Instalación Rápida

### 1. En Oracle Cloud VM (Ubuntu 20.04+)

```bash
# Actualizar sistema
sudo apt update && sudo apt upgrade -y

# Instalar Java 17
sudo apt install openjdk-17-jre-headless -y

# Descargar Minecraft Forge Server
cd /opt/minecraft
sudo wget https://maven.minecraftforge.net/net/minecraftforge/forge/1.20.1-47.2.0/forge-1.20.1-47.2.0-installer.jar

# Instalar Forge
sudo java -jar forge-1.20.1-47.2.0-installer.jar nogui --installServer

# Ejecutar el servidor (la primera vez generará archivos)
sudo chmod +x run.sh
sudo ./run.sh nogui
```

### 2. Aceptar EULA

Editar `eula.txt`:
```
eula=true
```

### 3. Agregar Mods

Copiar archivos `.jar` de mods a la carpeta `mods/`

### 4. Configurar Propiedades

Editar `server.properties` con la configuración deseada

## Configuración Recomendada para Oracle Cloud

### server.properties (Optimizado)

```properties
# Red
server-port=25565
difficulty=2
max-players=20
simulation-distance=12
view-distance=10

# Performance
use-native-transport=true
network-compression-threshold=256
allow-flight=true

# Seguridad
spawn-protection=0
whitelist=false
enable-command-block=true
```

### JVM Flags (Run.sh optimizado)

```bash
java -Xmx6G -Xms4G \
  -XX:+UseG1GC \
  -XX:MaxGCPauseMillis=200 \
  -XX:+UnlinkSymbolsOnFailure \
  -XX:G1NewCollectionHeuristicPercent=30 \
  -XX:G1ReservePercent=20 \
  -XX:InitiatingHeapOccupancyPercent=35 \
  -XX:+DisableExplicitGC \
  -nogui \
  -jar forge-server.jar
```

## Mods Populares Recomendados

- **Quark** - Mejoras generales
- **JEI (Just Enough Items)** - Interfaz de recetas
- **Draconic Evolution** - Contenido avanzado
- **Industrial Craft** - Máquinas industriales
- **Thermal Expansion** - Energía y máquinas
- **Mystical Agriculture** - Cultivos mágicos

## Deploy con Docker

Ver `docker/Dockerfile` para deploy containerizado

## Mantención

### Backup
```bash
tar -czf backup_$(date +%Y%m%d_%H%M%S).tar.gz world/
```

### Monitoreo
```bash
# Ver logs en tiempo real
tail -f logs/latest.log
```

## Puertos Necesarios en Oracle Cloud

- **25565/TCP** - Minecraft Java Edition
- **25575/TCP** - RCON (administración remota, opcional)

## Notas Importantes

1. **Mods Compatibles**: Verificar que todos los mods sean compatibles con la versión de Minecraft
2. **Memory**: Asignar suficiente RAM según cantidad de jugadores
3. **Backups**: Realizar backups regulares del mundo
4. **Logs**: Revisar logs regularmente para detectar errores

## Soporte y Recursos

- [Minecraft Forge](https://files.minecraftforge.net/)
- [Curseforge - Mods](https://www.curseforge.com/minecraft/mods)
- [Oracle Cloud Free Tier](https://www.oracle.com/cloud/free/)
