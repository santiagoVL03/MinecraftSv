# Mods Recomendados para Servidor Minecraft 1.20.1

## Instalación
1. Descargar archivos `.jar` de mods
2. Colocar en la carpeta `mods/`
3. Reiniciar el servidor

## Mods Recomendados (Forge 1.20.1)

### Librerías (Necesarios)
- **Forge API**: https://files.minecraftforge.net/
- **MixinExtras**: Soporte para otros mods
- **LibX**: Librería común para muchos mods

### Utilidad
- **JEI (Just Enough Items)**: Interfaz visual de recetas
  - Descargar: https://www.curseforge.com/minecraft/mods/jei
  
- **WAILA (What Am I Looking At)**: Información de bloques
  - Descargar: https://www.curseforge.com/minecraft/mods/waila
  
- **Quark**: Mejoras generales al juego
  - Descargar: https://www.curseforge.com/minecraft/mods/quark

### Contenido y Aventura
- **Draconic Evolution**: Contenido avanzado con dragones
  - Descargar: https://www.curseforge.com/minecraft/mods/draconic-evolution
  
- **Thermal Expansion**: Máquinas y sistemas de energía
  - Descargar: https://www.curseforge.com/minecraft/mods/thermal-expansion
  
- **Industrial Craft**: Máquinas industriales clásicas
  - Descargar: https://www.curseforge.com/minecraft/mods/industrial-craft

### Agricultura y Cultivos
- **Mystical Agriculture**: Cultivos avanzados
  - Descargar: https://www.curseforge.com/minecraft/mods/mystical-agriculture
  
- **Farming for Blockheads**: Mejorado para agricultura
  - Descargar: https://www.curseforge.com/minecraft/mods/farming-for-blockheads

### Magia
- **Ars Nouveau**: Sistema de magia personalizable
  - Descargar: https://www.curseforge.com/minecraft/mods/ars-nouveau
  
- **Botania**: Magia de plantas y flores
  - Descargar: https://www.curseforge.com/minecraft/mods/botania

### Almacenamiento
- **Applied Energistics 2**: Sistema de almacenamiento masivo
  - Descargar: https://www.curseforge.com/minecraft/mods/applied-energistics-2
  
- **Sophisticated Storage**: Mejora en almacenamiento
  - Descargar: https://www.curseforge.com/minecraft/mods/sophisticated-storage

### Construcción y Decoración
- **Create**: Sistema de engranajes y construcción mecánica
  - Descargar: https://www.curseforge.com/minecraft/mods/create
  
- **Supplementaries**: Bloques decorativos adicionales
  - Descargar: https://www.curseforge.com/minecraft/mods/supplementaries

### Optimización (Recomendado para Servidor)
- **Sodium**: Optimización gráfica (solo cliente, pero reduce lag)
- **Starlight**: Optimización de iluminación
- **Lithium**: Optimización de rendimiento del servidor
  - Descargar: https://www.curseforge.com/minecraft/mods/lithium

### Seguridad y Administración
- **Spark**: Monitor de rendimiento del servidor
  - Descargar: https://www.curseforge.com/minecraft/mods/spark
  
- **Prism**: Sistema de logging de cambios
  - Descargar: https://www.curseforge.com/minecraft/mods/prism

## Paquetes de Mods Recomendados

Si prefieres un pack completo, considera:

1. **Modpacks desde CurseForge**: https://www.curseforge.com/minecraft/modpacks
   - Sky Factory
   - All the Mods
   - FTB Skies
   - Enigmatica

2. **Modpacks desde Modrinth**: https://modrinth.com/modpacks

## Instalación Manual

```bash
# Descargar mod (ejemplo con wget)
cd /minecraft/mods
wget https://cdn.example.com/mod-name.jar

# Listar mods instalados
ls -la

# Reiniciar servidor
cd ..
./scripts/run.sh
```

## Verificación de Compatibilidad

- **Versión de Forge**: 1.20.1-47.2.0
- **Versión de Java**: 17+
- **Verificar**: Todos los mods deben ser para Minecraft 1.20.1 Forge

## Resolución de Problemas

### El servidor no inicia
- Verificar que los mods sean compatibles con 1.20.1
- Ver logs: `tail -f logs/latest.log`
- Probar sin mods para encontrar el conflictivo

### Bajo rendimiento
- Reducir `view-distance` en server.properties
- Reducir cantidad de mods
- Aumentar memoria JVM

### Mod conflictivo
1. Crear backup
2. Remover mods sospechosos
3. Reiniciar servidor
4. Agregar mods de uno en uno

## Recursos Útiles

- CurseForge: https://www.curseforge.com/minecraft/mods
- Modrinth: https://modrinth.com/mods
- Minecraft Forge: https://files.minecraftforge.net/
- Forge Discord: https://discordapp.com/invite/UvedJ9m
