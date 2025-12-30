# Início Rápido - Quick Start Guide

## 🚀 Inicio en 5 Minutos

### En tu máquina local (Windows/Mac/Linux)

```bash
# 1. Clonar proyecto
git clone <tu-repo> MinecraftSv
cd MinecraftSv

# 2. Revisar estructura
ls -la
```

### En Oracle Cloud VM (Ubuntu)

```bash
# 1. Conectarse a VM
ssh -i tu_clave.pem ubuntu@IP_DE_TU_VM

# 2. Clonar o descargar proyecto
cd ~
git clone <tu-repo> MinecraftSv
cd MinecraftSv

# 3. Ejecutar instalador (requiere sudo)
sudo bash scripts/install.sh

# Esto instala:
# ✓ Java 17
# ✓ Minecraft Forge Server 1.20.1
# ✓ Archivos de configuración
# ✓ Scripts de mantenimiento
```

## 📋 Estructura de Carpetas

```
MinecraftSv/
├── README.md                    # Documentación principal
├── scripts/                     # Scripts de utilidad
│   ├── install.sh              # ★ Ejecutar primero
│   ├── run.sh                  # Iniciar servidor
│   ├── backup.sh               # Hacer backup
│   ├── monitor.sh              # Ver logs
│   └── update.sh               # Actualizar
├── docker/                      # Configuración Docker (opcional)
│   ├── Dockerfile
│   └── docker-compose.yml
├── properties/                  # Archivos de configuración
│   ├── server.properties.template
│   └── forge.conf
├── docs/                        # Documentación
│   ├── ORACLE_CLOUD_DEPLOY.md  # ★ Guía despliegue
│   ├── MODS.md                 # Lista de mods
│   ├── TROUBLESHOOTING.md      # Solución problemas
│   └── QUICK_START.md          # Este archivo
└── .env.example                # Variables de configuración
```

## ⚡ Comandos Esenciales (Después de Instalar)

```bash
# Cambiar a directorio de servidor
cd /opt/minecraft

# Ver estado del servidor
sudo systemctl status minecraft

# Iniciar servidor
sudo systemctl start minecraft

# Detener servidor
sudo systemctl stop minecraft

# Reiniciar servidor
sudo systemctl restart minecraft

# Ver logs en vivo
sudo tail -f logs/latest.log

# Hacer backup
sudo bash scripts/backup.sh
```

## 🎮 Conectar desde Cliente Minecraft

1. Abrir Minecraft Java Edition
2. Ir a: `Multijugador → Agregar servidor`
3. Ingresar:
   - **Nombre**: Mi Servidor
   - **IP**: `<IP_PÚBLICA_DE_TU_VM>`
   - **Puerto**: `25565`
4. ¡Conectar!

## 📦 Agregar Mods

1. Descargar mods desde [CurseForge](https://www.curseforge.com/minecraft/mods)
   - Filtrar por: **Minecraft 1.20.1** y **Forge**

2. Copiar a servidor:
   ```bash
   scp -i tu_clave.pem mod-archivo.jar ubuntu@IP:/tmp/
   sudo mv /tmp/mod-archivo.jar /opt/minecraft/mods/
   sudo chown minecraft:minecraft /opt/minecraft/mods/mod-archivo.jar
   ```

3. Reiniciar servidor:
   ```bash
   sudo systemctl restart minecraft
   ```

## ⚙️ Configuración Básica

Editar archivo de configuración:
```bash
sudo nano /opt/minecraft/server.properties
```

Cambios útiles:
```properties
max-players=20              # Aumentar/disminuir jugadores
difficulty=2                # 0=paz, 1=fácil, 2=normal, 3=difícil
pvp=true                   # Habilitar/deshabilitar PvP
view-distance=10           # Distancia de vista (10 es estándar)
simulation-distance=12     # Distancia de simulación
```

Guardar: `Ctrl+O` → Enter → `Ctrl+X`

## 🔧 Optimización para Oracle Cloud

### Configuración de Memoria (6GB disponible)

```bash
# Editar run.sh
sudo nano /opt/minecraft/scripts/run.sh

# Cambiar:
XMX=6G      # RAM máxima
XMS=4G      # RAM mínima
```

### Rendimiento

```properties
# En server.properties
view-distance=8
simulation-distance=8
max-players=15
```

## 🔐 Seguridad Básica

```bash
# 1. Actualizar sistema
sudo apt update && sudo apt upgrade -y

# 2. Habilitar firewall
sudo ufw allow 22/tcp
sudo ufw allow 25565/tcp
sudo ufw enable

# 3. Cambiar contraseña SSH (si aplica)
sudo passwd ubuntu

# 4. Whitelist de jugadores (opcional)
# En consola del servidor:
# whitelist add NombreJugador
```

## 📊 Monitoreo

```bash
# Ver uso de recursos en tiempo real
htop

# Ver logs del servidor
sudo journalctl -u minecraft -f

# Búsqueda de errores
sudo grep ERROR logs/latest.log

# Espacio en disco
df -h

# Memoria disponible
free -h
```

## 🆘 Problemas Comunes

| Problema | Solución |
|----------|----------|
| "Connection timed out" | Verificar IP, firewall, puerto abierto |
| Servidor se cierra | Ver logs: `tail -f logs/latest.log` |
| Bajo FPS/TPS | Reducir view-distance, disminuir mods |
| Puerto ya en uso | `sudo ss -tulpn \| grep 25565` |
| Mods no cargan | Verificar carpeta mods, reiniciar |
| Sin espacio | `df -h` y limpiar logs antiguos |

Ver archivo [TROUBLESHOOTING.md](docs/TROUBLESHOOTING.md) para más.

## 📚 Documentación Completa

- **[ORACLE_CLOUD_DEPLOY.md](docs/ORACLE_CLOUD_DEPLOY.md)** - Guía paso a paso Oracle Cloud
- **[MODS.md](docs/MODS.md)** - Lista de mods recomendados
- **[TROUBLESHOOTING.md](docs/TROUBLESHOOTING.md)** - Solución de problemas
- **[README.md](README.md)** - Documentación principal

## 🎯 Checklist de Despliegue

- [ ] VM creada en Oracle Cloud
- [ ] Grupo de seguridad configurado (puerto 25565)
- [ ] SSH conectado
- [ ] Instalador ejecutado (`install.sh`)
- [ ] Primera ejecución completada
- [ ] `eula.txt` modificado
- [ ] `server.properties` configurado
- [ ] Mods agregados (opcional)
- [ ] Servidor iniciado con systemd
- [ ] Conectado desde cliente Minecraft
- [ ] Backup configurado
- [ ] Firewall habilitado

## 💡 Tips

1. **Siempre hacer backup antes de cambios importantes**
   ```bash
   sudo bash /opt/minecraft/scripts/backup.sh
   ```

2. **Crear un servidor de prueba antes de producción**
   - Probar mods en VM diferente
   - Verificar compatibilidad

3. **Revisar logs regularmente**
   ```bash
   sudo tail -100 logs/latest.log
   ```

4. **Mantener Java actualizado**
   ```bash
   sudo apt update && sudo apt upgrade openjdk-17-jre-headless
   ```

5. **Documentar cambios**
   - Qué mods agregaste
   - Cambios de configuración
   - Problemas resueltos

## 🌐 Recursos Útiles

- [Minecraft Forge](https://files.minecraftforge.net/)
- [CurseForge Mods](https://www.curseforge.com/minecraft/mods)
- [Modrinth](https://modrinth.com/)
- [Minecraft Wiki](https://minecraft.wiki/)
- [Oracle Cloud Free](https://www.oracle.com/cloud/free/)
- [Minecraft Server Properties](https://minecraft.wiki/w/Server.properties)

## ✅ Listo

¡Tu servidor de Minecraft está listo para jugar! 🎉

Si tienes dudas, revisa la documentación completa en la carpeta `docs/`.

**¡Diviértete!** 🎮
