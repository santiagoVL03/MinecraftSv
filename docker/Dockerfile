FROM openjdk:17-jdk-slim

LABEL maintainer="Minecraft Server"
LABEL description="Servidor Minecraft con Forge y Mods"

# Instalar dependencias
RUN apt-get update && apt-get install -y \
    wget \
    curl \
    git \
    && rm -rf /var/lib/apt/lists/*

# Crear usuario de minecraft
RUN useradd -r -m -s /bin/bash minecraft

# Directorio de trabajo
WORKDIR /minecraft

# Copiar archivos del servidor
COPY --chown=minecraft:minecraft . .

# Crear directorios necesarios
RUN mkdir -p mods config logs world && \
    chown -R minecraft:minecraft /minecraft

# Cambiar a usuario de minecraft
USER minecraft

# Puerto de Minecraft
EXPOSE 25565

# Volúmenes para persistencia
VOLUME ["/minecraft/world", "/minecraft/mods", "/minecraft/config", "/minecraft/logs"]

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=30s --retries=3 \
    CMD curl -f http://localhost:25565 || exit 1

# Script de entrada
ENTRYPOINT ["/bin/bash", "scripts/run.sh"]
