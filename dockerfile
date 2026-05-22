FROM node:22-alpine

WORKDIR /app

ENV NPM_CONFIG_ENGINE_STRICT=false

# Instalar dependencias adicionales
RUN npm install -g typescript tsx

COPY package*.json ./
COPY prisma ./prisma/

RUN npm install --no-audit --no-fund

# Generar cliente de Prisma
RUN npx prisma generate

COPY . .

EXPOSE 3000

CMD ["sh", "-c", "npx prisma migrate deploy && node server.js"]