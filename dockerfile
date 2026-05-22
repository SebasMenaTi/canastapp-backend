FROM node:22-alpine

WORKDIR /app

# Configurar npm para ignorar versiones de engine
RUN npm config set engine-strict false

# Copiar archivos de dependencias
COPY package*.json ./
COPY prisma ./prisma/

# Instalar dependencias (ignorando advertencias)
RUN npm install --no-audit --no-fund

# Generar cliente de Prisma
RUN npx prisma generate

# Copiar el resto del código
COPY . .

# Exponer puerto
EXPOSE 3000

# Comando para iniciar
CMD ["sh", "-c", "npx prisma migrate deploy && node server.js"]