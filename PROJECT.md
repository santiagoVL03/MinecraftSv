# Proyecto: Servidor Minecraft Forge con Mods para Oracle Cloud

## 📊 Resumen del Proyecto

Este proyecto proporciona una solución completa y lista para usar de un servidor Minecraft Java Edition con soporte para mods (usando Minecraft Forge), optimizado para desplegarse en una máquina virtual de Oracle Cloud.

**Versiones:**
- Minecraft: 1.20.1
- Forge: 47.2.0
- Java: OpenJDK 17 LTS
- SO: Ubuntu 20.04 LTS o superior

## 📁 Estructura del Proyecto

```
MinecraftSv/
│
├── 📄 README.md                    # Documentación general
├── 📄 SETUP.md                     # Guía paso a paso de configuración
├── 📄 .env.example                 # Variables de configuración
│
├── 📁 scripts/                     # Scripts de automatización
│   ├── install.sh                  # ⭐ Instalador principal (ejecutar primero)
│   ├── run.sh                      # Script de inicio del servidor
│   ├── backup.sh                   # Script para hacer backups
│   ├── monitor.sh                  # Monitor de logs en tiempo real
│   ├── update.sh                   # Script de actualización
│   └── create-structure.sh         # Crear estructura de directorios
│
├── 📁 docs/                        # Documentación completa
│   ├── QUICK_START.md              # Inicio rápido (5 minutos)
│   ├── ORACLE_CLOUD_DEPLOY.md      # Guía detallada de Oracle Cloud
│   ├── MODS.md                     # Lista de mods recomendados
│   └── TROUBLESHOOTING.md          # Solución de problemas
│
├── 📁 docker/                      # Configuración Docker (opcional)
│   ├── Dockerfile                  # Imagen Docker del servidor
│   └── docker-compose.yml          # Compose para orquestación
│
├── 📁 properties/                  # Archivos de configuración
│   ├── server.properties.template  # Plantilla de propiedades
│   └── forge.conf                  # Configuración de Forge
│
└── 📁 systemd/                     # Archivos de servicio Linux
    └── minecraft.service.template  # Template de servicio systemd
```

## 🚀 Inicio Rápido

### En Oracle Cloud VM (Ubuntu)

```bash
# 1. Clonar proyecto
git clone <repositorio> ~/MinecraftSv
cd ~/MinecraftSv

# 2. Ejecutar instalador (require sudo)
sudo bash scripts/install.sh

# 3. Configurar y iniciar
cd /opt/minecraft
sudo systemctl start minecraft
sudo systemctl enable minecraft

# 4. Conectar desde cliente Minecraft con tu IP pública
```

⏱️ **Tiempo total:** ~45 minutos

## ✨ Características

- ✅ **Instalación Automática** - Script de instalación completo
- ✅ **Optimizado para Oracle Cloud** - Configuración específica para VM
- ✅ **Soporte para Mods** - Forge + facilidad para agregar mods
- ✅ **Auto-inicio** - Systemd para iniciar automáticamente
- ✅ **Backup Automático** - Scripts de backup y restauración
- ✅ **Monitoreo** - Herramientas de monitoreo y logs
- ✅ **Docker Opcional** - Dockerfile incluido para containerización
- ✅ **Documentación Completa** - Guías paso a paso para todo

## 📋 Requisitos

### Hardware Mínimo
- **CPU:** 1 core
- **RAM:** 2GB mínimo (4GB recomendado, 8GB+ óptimo)
- **Disco:** 20GB (mínimo para servidor sin muchos mods)
- **Red:** Puerto 25565 abierto

### Software
- **SO:** Ubuntu 18.04+ (recomendado 20.04 LTS o 22.04 LTS)
- **Java:** Instalado automáticamente (OpenJDK 17)
- **Git:** Opcional (para clonar repo)

### Oracle Cloud
- Cuenta creada y activa
- Instancia VM creada
- Grupo de seguridad configurado
- IP pública asignada

## 🎯 Uso Principal

### Instalar y Configurar
```bash
sudo bash scripts/install.sh
```

### Iniciar Servidor
```bash
sudo systemctl start minecraft
sudo systemctl status minecraft
```

### Ver Logs
```bash
sudo tail -f /opt/minecraft/logs/latest.log
```

### Agregar Mods
1. Descargar de [CurseForge](https://www.curseforge.com/minecraft/mods)
2. Copiar a `/opt/minecraft/mods/`
3. Reiniciar: `sudo systemctl restart minecraft`

### Hacer Backup
```bash
sudo bash /opt/minecraft/scripts/backup.sh
```

### Configurar Auto-backup
```bash
sudo crontab -e
# Agregar: 0 3 * * * cd /opt/minecraft && sudo -u minecraft bash scripts/backup.sh
```

## 📚 Documentación

| Archivo | Contenido |
|---------|----------|
| **README.md** | Documentación general del proyecto |
| **SETUP.md** | Guía paso a paso completa (45 min) |
| **docs/QUICK_START.md** | Inicio rápido (5 minutos) |
| **docs/ORACLE_CLOUD_DEPLOY.md** | Guía detallada de Oracle Cloud |
| **docs/MODS.md** | Lista de mods recomendados |
| **docs/TROUBLESHOOTING.md** | Solución de problemas comunes |

## 🔧 Archivos Clave

### Scripts
- `scripts/install.sh` - Instalador completo
- `scripts/run.sh` - Iniciar servidor con flags JVM optimizados
- `scripts/backup.sh` - Backup del mundo y configuración
- `scripts/monitor.sh` - Monitorear logs en tiempo real
- `scripts/update.sh` - Actualizar mods/servidor

### Configuración
- `properties/server.properties.template` - Propiedades del servidor
- `properties/forge.conf` - Configuración de Forge
- `systemd/minecraft.service.template` - Servicio systemd
- `docker/Dockerfile` - Imagen Docker
- `docker/docker-compose.yml` - Orquestación Docker

## 💰 Costos

### Oracle Cloud Always Free Tier
- **2 máquinas VM.Standard.E2.1.Micro:** GRATIS
- **20GB almacenamiento:** GRATIS
- **Transferencia de datos egreso:** GRATIS

**Total para Free Tier:** $0 USD/mes

### Con recursos pagos (si necesitas más)
Ejemplo: VM.Standard.E4.Flex (2 OCPU, 8GB RAM)
- Aproximadamente: $40-50 USD/mes

## 🛠️ Configuración Recomendada

### Para 10-20 jugadores
```properties
max-players=20
view-distance=10
simulation-distance=12
difficulty=2
```

### Para 20-50 jugadores
```properties
max-players=50
view-distance=8
simulation-distance=8
# Requiere más mods de optimización
```

### JVM Flags Optimizados
```bash
-Xmx6G -Xms4G -XX:+UseG1GC -XX:MaxGCPauseMillis=200
```

## 🔐 Seguridad

- ✅ Usuario de sistema dedicado (minecraft)
- ✅ Firewall configurado
- ✅ SSH con claves privadas
- ✅ Actualizaciones de seguridad automáticas
- ✅ Whitelist de jugadores (opcional)

## 📊 Monitoreo y Mantenimiento

```bash
# Ver estado del servidor
sudo systemctl status minecraft

# Ver logs en tiempo real
sudo tail -f /opt/minecraft/logs/latest.log

# Ver uso de recursos
htop

# Espacio en disco
df -h

# Memoria disponible
free -h

# Hacer backup manual
sudo bash /opt/minecraft/scripts/backup.sh
```

## 🎮 Mods Recomendados

- **JEI (Just Enough Items)** - Interfaz de recetas
- **Quark** - Mejoras generales
- **Thermal Expansion** - Energía y máquinas
- **Create** - Mecánica avanzada
- **Mystical Agriculture** - Cultivos mágicos
- **Draconic Evolution** - Contenido avanzado

Ver [docs/MODS.md](docs/MODS.md) para lista completa.

## 🐳 Docker (Opcional)

```bash
# Construir imagen
docker build -f docker/Dockerfile -t minecraft-forge .

# Correr con compose
docker-compose -f docker/docker-compose.yml up -d
```

## 🆘 Solución de Problemas

Problemas comunes y soluciones:

- **El servidor no inicia:** Ver logs: `tail -f logs/latest.log`
- **No puedo conectar:** Verificar IP pública y grupo de seguridad
- **Bajo rendimiento:** Reducir `view-distance`, aumentar RAM
- **Mods no cargan:** Verificar compatibilidad de versión
- **Poco espacio:** Limpiar logs, mover backups

Ver [docs/TROUBLESHOOTING.md](docs/TROUBLESHOOTING.md) para más.

## 📞 Soporte y Recursos

- [Minecraft Forge](https://files.minecraftforge.net/)
- [CurseForge Mods](https://www.curseforge.com/minecraft/mods)
- [Modrinth](https://modrinth.com/)
- [Minecraft Wiki](https://minecraft.wiki/)
- [Oracle Cloud Free Tier](https://www.oracle.com/cloud/free/)

## 📝 Licencia

Este proyecto es de código abierto y está disponible bajo licencia MIT.

Minecraft es propiedad intelectual de Mojang Studios.

## ✅ Checklist de Despliegue

- [ ] Clonar repositorio
- [ ] Crear VM en Oracle Cloud
- [ ] Configurar grupo de seguridad
- [ ] Conectar por SSH
- [ ] Ejecutar `install.sh`
- [ ] Editar `server.properties`
- [ ] Iniciar servidor
- [ ] Conectar desde cliente Minecraft
- [ ] Agregar mods (opcional)
- [ ] Configurar backups automáticos
- [ ] Habilitar firewall

## 🎯 Siguiente Paso

Comienza con la guía **[SETUP.md](SETUP.md)** para instrucciones paso a paso.

---

**¡Disfruta tu servidor de Minecraft!** 🎮
