# Troubleshooting - Solución de Problemas

## Problemas Comunes y Soluciones

### El servidor no inicia

#### Síntoma: Error de Java no encontrado
```
bash: java: command not found
```

**Solución:**
```bash
# Verificar Java instalado
java -version

# Si no está instalado
sudo apt install openjdk-17-jre-headless -y
```

---

#### Síntoma: Error de permisos
```
Permission denied: ./run.sh
```

**Solución:**
```bash
# Dar permisos de ejecución
sudo chmod +x scripts/run.sh
sudo chmod +x scripts/install.sh

# O para todos los scripts
sudo chmod +x scripts/*.sh
```

---

#### Síntoma: Puerto ya en uso
```
Address already in use: bind
```

**Solución:**
```bash
# Ver qué está usando el puerto 25565
sudo ss -tulpn | grep 25565

# Matar el proceso (reemplazar PID)
sudo kill -9 <PID>

# O cambiar el puerto en server.properties
server-port=25566
```

---

### El servidor cierra inesperadamente

#### Síntoma: Crash con "OutOfMemoryError"
```
java.lang.OutOfMemoryError: Java heap space
```

**Solución:**
```bash
# Aumentar memoria en run.sh
XMX=8G  # Aumentar de 6G a 8G
XMS=6G  # Aumentar de 4G a 6G

# Guardar y reiniciar servidor
```

---

#### Síntoma: "Too many open files"

**Solución:**
```bash
# Aumentar límite de archivos abiertos
sudo ulimit -n 65536

# Permanentemente, editar:
sudo nano /etc/security/limits.conf

# Agregar:
minecraft soft nofile 65536
minecraft hard nofile 65536

# Guardar y reiniciar
```

---

### Problemas de Mods

#### Síntoma: Mod no funciona, conflicto con otro mod
```
[ERROR] [Launcher]: Net handler exception: java.io.IOException: An existing connection was forcibly closed by the remote host
```

**Solución:**
1. Hacer backup de mods:
   ```bash
   cp -r mods/ mods_backup/
   ```

2. Remover el mod sospechoso

3. Reiniciar servidor:
   ```bash
   sudo systemctl restart minecraft
   ```

4. Verificar logs:
   ```bash
   tail -f logs/latest.log
   ```

5. Agregar mods de uno en uno para identificar conflicto

---

#### Síntoma: Mods descargados pero no aparecen
```
[WARN]: No mods found in mods folder
```

**Solución:**
```bash
# Verificar permisos
sudo ls -la /opt/minecraft/mods/

# Cambiar permisos si es necesario
sudo chown minecraft:minecraft /opt/minecraft/mods/*.jar
sudo chmod 644 /opt/minecraft/mods/*.jar

# Reiniciar servidor
```

---

#### Síntoma: Versión de mod incompatible
```
[ERROR] Mod [modname] is not compatible with Forge version
```

**Solución:**
- Descargar la versión correcta del mod para Minecraft 1.20.1
- Verificar en CurseForge o Modrinth
- Remover versión incorrecta antes de agregar la correcta

---

### Problemas de Rendimiento

#### Síntoma: TPS bajo (ticks por segundo)
```
[WARN] [Server thread]: Can't keep up! Is the server overloaded?
```

**Solución:**

1. **Reducir vista de jugadores:**
   ```properties
   view-distance=8
   simulation-distance=8
   ```

2. **Reducir mods:**
   - Remover mods pesados
   - Verificar cuáles consumen más CPU

3. **Optimizar JVM:**
   ```bash
   # En run.sh, cambiar flags
   -XX:MaxGCPauseMillis=100
   -XX:G1NewCollectionHeuristicPercent=20
   ```

4. **Aumentar RAM:**
   ```bash
   XMX=10G
   XMS=8G
   ```

5. **Aumentar especificaciones de VM:**
   - En Oracle Cloud, escalar a más OCPU/RAM

---

#### Síntoma: Lag al colocar/romper bloques
```
Retraso variable en acciones
```

**Solución:**
- Reducir `max-players`
- Aumentar `simulation-distance` en config
- Verificar uso de CPU con: `htop`
- Revisar si hay muchos mods pesados

---

### Problemas de Conexión

#### Síntoma: "Connection timed out" desde cliente
```
java.io.IOException: Connection refused
```

**Solución:**
1. Verificar que servidor está corriendo:
   ```bash
   sudo systemctl status minecraft
   ```

2. Verificar puerto abierto:
   ```bash
   sudo ss -tulpn | grep 25565
   ```

3. En Oracle Cloud, verificar grupo de seguridad:
   - Debe permitir TCP puerto 25565 desde 0.0.0.0/0

4. Probar conectividad:
   ```bash
   telnet <IP_SERVIDOR> 25565
   ```

---

#### Síntoma: "Failed to bind to port"

**Solución:**
```bash
# Ver qué está usando el puerto
sudo netstat -tulpn | grep 25565

# Matar proceso anterior
sudo systemctl stop minecraft
sudo sleep 5
sudo systemctl start minecraft
```

---

### Problemas de Backup/Almacenamiento

#### Síntoma: Espacio en disco bajo
```
No space left on device
```

**Solución:**
```bash
# Ver uso de disco
df -h

# Limpiar logs
sudo find /opt/minecraft/logs -name "*.log.*" -delete

# Comprimir logs
sudo gzip /opt/minecraft/logs/latest.log

# Mover backups antiguos
sudo mv /opt/minecraft/backups/*.tar.gz /media/external-backup/

# Expandir almacenamiento en Oracle Cloud
# (requiere acción manual en console)
```

---

#### Síntoma: Backup muy lento
```
Compresión lenta de archivos
```

**Solución:**
```bash
# Usar compresión más rápida
tar -cf archivo.tar world/  # Sin compresión
# O reducir tamaño del mundo con limpieza:
# - Remover chunks no visitados
# - Usar herramientas de limpieza (Chunky)
```

---

### Problemas de Administración

#### Síntoma: No puedo escribir comandos en consola
```
Servidor no responde a comandos
```

**Solución:**
```bash
# Conectarse a consola correctamente
sudo systemctl status minecraft  # Ver si está corriendo

# Si usa screen:
sudo screen -r minecraft  # Conectarse
# Escribir comando
# Ctrl+A, luego D para desconectar
```

---

#### Síntoma: Whitelist no funciona
```
Jugador no autorizado [jugador]
```

**Solución:**
```bash
# Verificar que whitelist esté habilitada en server.properties
white-list=true

# Desde consola del servidor (dentro del screen):
whitelist add NombreJugador

# Verificar en archivo whitelist.json
cat whitelist.json
```

---

### Comandos Útiles para Diagnosis

```bash
# Estado del servidor
sudo systemctl status minecraft

# Ver logs en tiempo real
sudo tail -f /opt/minecraft/logs/latest.log

# Búsqueda de errores en logs
sudo grep ERROR /opt/minecraft/logs/latest.log

# Uso de recursos
htop

# Conexiones de red
sudo ss -tulpn | grep java

# Espacio en disco
df -h

# Memoria disponible
free -h

# Procesos de Java
ps aux | grep java

# Reiniciar servidor
sudo systemctl restart minecraft

# Ver servicio completo
sudo journalctl -u minecraft -n 100
```

---

## Recursos de Soporte

- **Forge Issues**: https://github.com/MinecraftForge/MinecraftForge/issues
- **Minecraft Discord**: https://discordapp.com/invite/minecraft
- **Forge Discord**: https://discordapp.com/invite/UvedJ9m
- **CurseForge Support**: https://www.curseforge.com/support
- **Minecraft Logs Analyzer**: https://www.mclo.gs/

---

## Prevención Futura

1. **Mantén backups regulares:**
   ```bash
   # Cron job automático
   0 3 * * * cd /opt/minecraft && bash scripts/backup.sh
   ```

2. **Monitorea logs:**
   ```bash
   # Alertas de errores
   tail -f logs/latest.log | grep ERROR
   ```

3. **Actualiza sistema:**
   ```bash
   sudo apt update && sudo apt upgrade -y
   ```

4. **Prueba con nuevo servidor de prueba:**
   - Antes de agregar mods en producción
   - Verifica compatibilidad

5. **Documenta cambios:**
   - Qué mods agregaste
   - Cambios de configuración
   - Versiones de Forge/Java
