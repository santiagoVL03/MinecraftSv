# Guía de Despliegue en Oracle Cloud

## Paso 1: Crear una Instancia VM en Oracle Cloud

### Requisitos Mínimos
- **Forma**: VM.Standard.E4.Flex (recomendado)
- **Memoria**: 8 GB (mínimo 4 GB)
- **CPU**: 2 cores
- **Almacenamiento**: 100 GB SSD
- **SO**: Ubuntu 20.04 LTS o 22.04 LTS
- **Red**: Asignar IP pública

### Pasos en Oracle Cloud Console

1. **Instancias Compute**
   - Ir a: Compute → Instancias
   - Click en "Crear Instancia"

2. **Configuración Básica**
   - Nombre: `minecraft-server`
   - Compartimento: Seleccionar tu compartimento
   - Imagen: Ubuntu 20.04 LTS (Canonical)

3. **Configuración de Forma**
   - Tipo: Optimizada para memoria (E4.Flex)
   - OCPU: 2
   - Memoria: 8 GB

4. **Almacenamiento**
   - Volumen de inicio: 100 GB
   - Tipo: SSD (performance)

5. **Networking**
   - VCN: Crear nueva o usar existente
   - Subred: Pública
   - IP Pública: Asignar

6. **SSH Key**
   - Descargar y guardar la clave privada (.pem)
   - **Importante**: Guardar en lugar seguro

7. **Click en "Crear Instancia"**
   - Esperar a que la instancia se inicie (2-3 minutos)

## Paso 2: Configurar Grupo de Seguridad

### Agregar Regla de Entrada

1. En Oracle Cloud Console
2. Ir a: Red de nube virtual (VCN) → Subredes
3. Seleccionar tu subred
4. Grupos de Seguridad de Red
5. Seleccionar tu grupo de seguridad
6. Agregar regla de ingreso:

```
Protocolo: TCP
Puerto: 25565
Origen: 0.0.0.0/0 (cualquiera) o tu IP específica
```

Opcional para RCON:
```
Protocolo: TCP
Puerto: 25575
Origen: Tu IP de administración
```

## Paso 3: Conectarse a la VM

### En Linux/macOS
```bash
chmod 600 tu_clave_privada.pem
ssh -i tu_clave_privada.pem ubuntu@IP_DE_TU_VM
```

### En Windows (PowerShell)
```powershell
$KeyPath = "C:\ruta\a\tu_clave.pem"
$HostName = "IP_DE_TU_VM"
ssh -i $KeyPath ubuntu@$HostName
```

### En Windows (PuTTY)
1. Descargar PuTTY
2. Convertir clave .pem a .ppk con PuTTYgen
3. Conectar a: ubuntu@IP_DE_TU_VM
4. Usar clave .ppk

## Paso 4: Instalar Servidor Minecraft

```bash
# Clonar o descargar el proyecto
cd ~
git clone <tu_repositorio> MinecraftSv
cd MinecraftSv

# Ejecutar instalador
sudo bash scripts/install.sh

# Esperar a que se complete (5-10 minutos)
```

## Paso 5: Configuración Inicial

```bash
# Cambiar a directorio
cd /opt/minecraft

# Primera ejecución (genera archivos)
sudo -u minecraft bash run.sh

# Esto mostrará varios mensajes
# Esperar hasta que diga "Done!" (2-5 minutos)
# Escribir en consola: stop
```

## Paso 6: Configurar Servidor

```bash
# Editar propiedades
sudo nano server.properties

# Cambiar según necesidad:
# - max-players=20
# - motd=Tu Servidor Minecraft
# - difficulty=2
# - pvp=true/false
# - white-list=true/false
```

## Paso 7: Agregar Mods

```bash
# En tu máquina local
# Descargar mods desde CurseForge/Modrinth

# Copiar a servidor
scp -i tu_clave.pem mod-name.jar ubuntu@IP_DE_TU_VM:/tmp/

# En la VM
sudo mv /tmp/mod-name.jar /opt/minecraft/mods/
sudo chown minecraft:minecraft /opt/minecraft/mods/mod-name.jar
```

## Paso 8: Iniciar Servidor Permanentemente

### Opción A: systemd (Recomendado)

```bash
# Crear archivo de servicio
sudo nano /etc/systemd/system/minecraft.service
```

Contenido:
```ini
[Unit]
Description=Minecraft Server with Forge
After=network.target

[Service]
Type=simple
User=minecraft
WorkingDirectory=/opt/minecraft
ExecStart=/bin/bash /opt/minecraft/run.sh
Restart=on-failure
RestartSec=30
StandardOutput=append:/opt/minecraft/logs/service.log
StandardError=append:/opt/minecraft/logs/service-error.log

[Install]
WantedBy=multi-user.target
```

Luego:
```bash
# Recargar systemd
sudo systemctl daemon-reload

# Habilitar servicio al iniciar
sudo systemctl enable minecraft

# Iniciar servidor
sudo systemctl start minecraft

# Ver estado
sudo systemctl status minecraft

# Ver logs
sudo journalctl -u minecraft -f
```

### Opción B: Screen (Simple)

```bash
# Instalar screen
sudo apt install screen -y

# Crear sesión persistente
sudo -u minecraft screen -S minecraft -d -m bash /opt/minecraft/run.sh

# Conectarse a la sesión
screen -r minecraft

# Desconectarse: Ctrl+A luego D
```

## Paso 9: Monitoreo y Mantenimiento

### Ver logs en tiempo real
```bash
sudo tail -f /opt/minecraft/logs/latest.log
```

### Hacer backup
```bash
cd /opt/minecraft
sudo bash scripts/backup.sh
```

### Detener servidor
```bash
# Via systemd
sudo systemctl stop minecraft

# Via screen
screen -r minecraft
# Escribir: stop
# Presionar Ctrl+A luego D
```

### Reiniciar servidor
```bash
sudo systemctl restart minecraft
```

## Resolución de Problemas

### El servidor usa mucha memoria

En `/opt/minecraft/run.sh`, cambiar:
```bash
XMX=4G  # Reducir de 6G a 4G
XMS=2G  # Reducir de 4G a 2G
```

### Rendimiento lento

En `server.properties`:
```properties
view-distance=8      # Reducir de 10
simulation-distance=8 # Reducir de 12
```

### Puerto ya en uso

```bash
# Ver qué está usando el puerto 25565
sudo netstat -tulpn | grep 25565

# O con ss (más moderno)
sudo ss -tulpn | grep 25565
```

### No puedo conectarme desde cliente

1. Verificar IP pública de la VM
2. Verificar que puerto 25565 esté abierto en grupo de seguridad
3. Intentar: `ping IP_DE_TU_VM`
4. Ver logs del servidor

## Costos Estimados Oracle Cloud

Con el tier gratuito:
- 2 instancias VM.Standard.E2.1.Micro GRATIS
- 20 GB de almacenamiento GRATIS

Sin tier gratuito (aproximado):
- VM.Standard.E4.Flex (2 OCPU, 8GB RAM): ~$0.15/hora
- 100GB almacenamiento: ~$1.70/mes
- Transferencia de datos: GRATIS (egreso)

**Total aproximado**: $40-50 USD/mes

## Respaldo de Datos

Siempre hacer backup antes de actualizaciones:

```bash
# Manual
sudo bash /opt/minecraft/scripts/backup.sh

# Automático (cron)
sudo crontab -e

# Agregar línea (backup diario a las 3 AM):
0 3 * * * cd /opt/minecraft && sudo -u minecraft bash scripts/backup.sh
```

## Seguridad Recomendada

1. **Actualizar sistema regularmente**
   ```bash
   sudo apt update && sudo apt upgrade -y
   ```

2. **Instalar Firewall**
   ```bash
   sudo apt install ufw -y
   sudo ufw allow 22/tcp  # SSH
   sudo ufw allow 25565/tcp  # Minecraft
   sudo ufw enable
   ```

3. **SSH sin contraseña** (ya configurado con clave)
   ```bash
   sudo nano /etc/ssh/sshd_config
   # Cambiar: PasswordAuthentication no
   sudo systemctl restart sshd
   ```

4. **Whitelist de jugadores** (opcional)
   ```bash
   # En server.properties
   white-list=true
   
   # En consola del servidor
   whitelist add NombreDelJugador
   ```

## Recursos Útiles

- Oracle Cloud Always Free: https://www.oracle.com/cloud/free/
- Minecraft Forge: https://files.minecraftforge.net/
- CurseForge Mods: https://www.curseforge.com/minecraft/mods
- Documentación Minecraft: https://minecraft.wiki/

¡Tu servidor estará listo para jugar en 30-45 minutos!
