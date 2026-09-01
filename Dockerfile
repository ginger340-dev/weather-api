# 1. Usar imagen base ligera de Node.js
FROM node:18-alpine

# 2. Crear directorio de trabajo en el contenedor
WORKDIR /usr/src/app

# 3. Copiar manifest de dependencias e instalarlas
COPY package*.json ./
RUN npm install --production

# 4. Copiar todo el código fuente
COPY . .

# 5. Exponer el puerto de la app (ajustar si usa otro puerto, ej: 3000, 8080)
EXPOSE 8080

# 6. Comando para iniciar la aplicación
CMD ["npm", "start"]