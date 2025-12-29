
# Dockerfile
# Imagen base AlmaLinux 9 (estable y compatible con RHEL)
FROM almalinux:9-minimal

# Instalar Node.js y npm desde los repos oficiales
# - microdnf es el gestor de paquetes en las imágenes minimal
RUN microdnf update -y && \
    microdnf install -y nodejs npm shadow-utils && \
    microdnf clean all

# Crear usuario no privilegiado
RUN useradd -u 10001 -m appuser

# Directorio de la aplicación
WORKDIR /app

# Copiar definición de paquetes (si existieran dependencias)
# Para este "Hola mundo" sin dependencias, esto no es estrictamente necesario,
# pero lo dejamos para proyectos reales.
COPY package*.json ./

# Instalar dependencias (no falla si no hay nada que instalar)
RUN npm ci --omit=dev || npm install --omit=dev

# Copiar el resto del código
COPY . .

# Cambiar propietario del directorio a usuario de la app
RUN chown -R appuser:appuser /app

# Usar usuario no root
USER appuser

# Exponer el puerto por defecto
EXPOSE 3000

# Comando de arranque
CMD ["npm", "start"]
