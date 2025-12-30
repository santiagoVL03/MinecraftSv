# 📋 IMPLEMENTACIÓN - PASO A PASO

## Fase 1: Preparación (5 minutos)

### 1.1 Crear Cuenta Oracle Cloud
- Ir a: https://www.oracle.com/cloud/free/
- Registrarse (requiere tarjeta de crédito, pero es GRATIS)
- Activar cuenta

### 1.2 Descargar Clave SSH
- En Oracle Cloud Console
- Compute → Instancias
- Crear par de claves
- **Guardar en lugar seguro** (No perder)

---

## Fase 2: Crear Infraestructura (10 minutos)

### 2.1 Crear Instancia VM

**En Oracle Cloud Console:**

1. **Compute → Instancias → Crear Instancia**

2. **Configuración:**
   - Nombre: `minecraft-server`
   - Imagen: Ubuntu 20.04 LTS
   - Forma: VM.Standard.E4.Flex
   - OCPU: 2 (ó VM.E2.1.Micro Free Tier)
   - Memoria: 8GB (ó 1GB para Free Tier)
   - Almacenamiento: 100GB SSD

3. **Networking:**
   - Asignar IP Pública: ✓ SI
   - Crear nueva VCN o usar existente

4. **SSH:**
   - Usar clave descargada

5. **Click en "Crear Instancia"**
   - Esperar 2-3 minutos

### 2.2 Configurar Firewall/Grupo de Seguridad

1. **Ir a: Red → VCN → Tu VCN → Grupos de Seguridad**
2. **Agregar Regla de Ingreso:**
   ```
   Protocolo: TCP
   Puerto: 25565
   Origen: 0.0.0.0/0
   ```

### 2.3 Obtener IP Pública

En Compute → Instancias, ver "Dirección IP Pública"

Ejemplo: `123.45.67.89`

---

## Fase 3: Instalar Servidor (15 minutos)

### 3.1 Conectar por SSH

**En tu máquina:**

```bash
# Linux/Mac
chmod 600 clave_privada.pem
ssh -i clave_privada.pem ubuntu@123.45.67.89

# Windows PowerShell
$KeyPath = "C:\ruta\clave.pem"
ssh -i $KeyPath ubuntu@123.45.67.89
```

### 3.2 Clonar Proyecto

```bash
cd ~
git clone https://github.com/tu-usuario/MinecraftSv.git
cd MinecraftSv
```

Si no tienes git:
```bash
sudo apt install git -y
# Luego repetir clone
```

### 3.3 Ejecutar Instalador

```bash
# Dar permisos
chmod +x scripts/install.sh

# Ejecutar
sudo bash scripts/install.sh
```

**Esto instala:**
- ✓ Java 17 JRE
- ✓ Minecraft Forge Server 1.20.1
- ✓ Archivos de configuración
- ✓ Usuario de sistema 'minecraft'
- ✓ Scripts de utilidad

Esperar a que termine (~5-10 minutos)

### 3.4 Primera Ejecución

```bash
# Cambiar directorio
cd /opt/minecraft

# Primera vez (genera mundo)
sudo -u minecraft bash run.sh
```

El servidor mostrará:
```
[XX:XX:XX] [main/INFO]: Starting Minecraft server...
[XX:XX:XX] [Server thread/INFO]: Done (X.XXXs)
```

Escribir en consola:
```
stop
```

Esperar a que se detenga.

---

## Fase 4: Configuración (10 minutos)

### 4.1 Editar Propiedades

```bash
sudo nano /opt/minecraft/server.properties
```

Cambios recomendados:
```properties
max-players=20
motd=Mi Servidor Minecraft
difficulty=2
pvp=true
view-distance=10
```

Guardar: **Ctrl+O** → Enter → **Ctrl+X**

### 4.2 Configurar Auto-inicio (systemd)

```bash
# Copiar plantilla
sudo cp systemd/minecraft.service.template /etc/systemd/system/minecraft.service

# Recargar systemd
sudo systemctl daemon-reload

# Habilitar para iniciar con el sistema
sudo systemctl enable minecraft

# Iniciar ahora
sudo systemctl start minecraft

# Verificar
sudo systemctl status minecraft
```

Deberías ver: `● minecraft.service - Minecraft Server with Forge Mods`
                `Active: active (running)`

---

## Fase 5: Verificación (5 minutos)

### 5.1 Verificar Servidor Corriendo

```bash
# En la VM
sudo systemctl status minecraft
sudo tail -50 /opt/minecraft/logs/latest.log
```

### 5.2 Conectar desde Cliente Minecraft

1. **Abre Minecraft Java Edition**
2. **Menú → Multijugador**
3. **Agregar servidor**
4. **Nombre:** Mi Servidor Minecraft
   **IP:** 123.45.67.89 (tu IP pública)
   **Puerto:** 25565
5. **¡Conectar!**

Deberías ver el servidor y poder entrar.

---

## Fase 6: Agregar Mods (Opcional - 10 minutos)

### 6.1 Descargar Mods

1. Ir a: https://www.curseforge.com/minecraft/mods
2. Filtrar por: **Minecraft 1.20.1** y **Forge**
3. Descargar archivos `.jar`

**Mods Recomendados:**
- JEI (Just Enough Items)
- Quark
- Thermal Expansion
- Create

### 6.2 Instalar Mods en Servidor

```bash
# En tu máquina (local)
scp -i clave_privada.pem mod-nombre.jar ubuntu@123.45.67.89:/tmp/

# En la VM
sudo mv /tmp/mod-nombre.jar /opt/minecraft/mods/
sudo chown minecraft:minecraft /opt/minecraft/mods/mod-nombre.jar

# Reiniciar servidor
sudo systemctl restart minecraft

# Esperar ~30 segundos a que cargue
sudo systemctl status minecraft
```

---

## Fase 7: Hacer Backup (Recomendado)

### 7.1 Backup Manual

```bash
cd /opt/minecraft
sudo bash scripts/backup.sh
```

### 7.2 Backup Automático (Cron)

```bash
# Editar crontab
sudo crontab -e

# Agregar línea (backup diario a las 3 AM)
0 3 * * * cd /opt/minecraft && sudo -u minecraft bash scripts/backup.sh
```

---

## Fase 8: Seguridad (5 minutos)

### 8.1 Habilitar Firewall

```bash
sudo apt install ufw -y
sudo ufw allow 22/tcp     # SSH
sudo ufw allow 25565/tcp  # Minecraft
sudo ufw enable
sudo ufw status
```

### 8.2 Actualizar Sistema

```bash
sudo apt update && sudo apt upgrade -y
```

---

## ✅ CHECKLIST FINAL

- [ ] Instancia creada en Oracle Cloud
- [ ] Clave SSH guardada
- [ ] IP Pública asignada
- [ ] Grupo de seguridad configurado (puerto 25565)
- [ ] Conectado por SSH
- [ ] `install.sh` ejecutado
- [ ] Servidor completó primera ejecución
- [ ] `server.properties` editado
- [ ] systemd configurado
- [ ] Servidor iniciado automáticamente
- [ ] Cliente Minecraft conectado exitosamente
- [ ] Mods agregados (opcional)
- [ ] Backup configurado
- [ ] Firewall habilitado

---

## 🆘 AYUDA RÁPIDA

### El servidor no inicia
```bash
sudo systemctl status minecraft
sudo tail -100 /opt/minecraft/logs/latest.log
```

### No puedo conectar desde cliente
- Verificar IP pública: `curl ifconfig.me`
- Verificar puerto abierto: Ver grupo de seguridad Oracle Cloud
- Verificar servidor corriendo: `sudo systemctl status minecraft`

### Mods no cargan
```bash
ls -la /opt/minecraft/mods/
# Deben tener permisos: -rw-r--r-- minecraft minecraft
```

### Bajo rendimiento
- Reducir `view-distance` a 8
- Reducir `simulation-distance` a 8
- Verificar mods pesados

Ver archivo **TROUBLESHOOTING.md** para más problemas.

---

## 📞 SOPORTE

**Documentación:**
- README.md - General
- QUICK_START.md - Inicio rápido
- ORACLE_CLOUD_DEPLOY.md - Despliegue detallado
- MODS.md - Instalación de mods
- TROUBLESHOOTING.md - Solución de problemas

**Recursos Externos:**
- Minecraft Forge: https://files.minecraftforge.net/
- CurseForge: https://www.curseforge.com/minecraft/mods
- Minecraft Wiki: https://minecraft.wiki/
- Oracle Cloud: https://www.oracle.com/cloud/

---

## 🎉 ¡FELICITACIONES!

Tu servidor de Minecraft con mods está listo.

**Tiempo total:** ~45-60 minutos
**Costo:** GRATIS (Oracle Cloud Always Free)

¡Que disfrutes tu servidor! 🎮
