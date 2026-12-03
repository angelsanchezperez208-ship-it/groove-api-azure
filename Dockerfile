# 1. Imagen base: Linux ligero (Alpine) con Node.js 22 ya instalado
FROM node:22-alpine

# 2. Carpeta de trabajo dentro del contenedor
WORKDIR /app

# 3. Copiar primero solo los archivos de dependencias (aprovecha la caché de Docker)
COPY package*.json ./

# 4. Instalar solo las dependencias de producción (sin nodemon)
RUN npm ci --omit=dev

# 5. Copiar el resto del código de la API
COPY . .

# 6. Variables de entorno y puerto que usa Express
ENV NODE_ENV=production
ENV PORT=5000
EXPOSE 5000

# 7. Comando que se ejecuta al iniciar el contenedor
CMD ["node", "backend/server.js"]