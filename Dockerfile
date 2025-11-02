# Usar Python slim como base (ya disponible localmente)
FROM python:3.11-slim

# Instalar Node.js 20 desde repositorios de Debian
RUN apt-get update && \
    apt-get install -y curl gnupg git python3 make g++ build-essential && \
    curl -fsSL https://deb.nodesource.com/setup_20.x | bash - && \
    apt-get install -y nodejs && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Copiar package.json y package-lock.json
COPY package*.json ./

# Instalar dependencias con logs detallados
RUN npm cache clean --force && \
    npm install --legacy-peer-deps --loglevel verbose

# Verificar instalación
RUN ls -la node_modules/@whiskeysockets/ && \
    ls -la node_modules/@hapi/ && \
    echo "Dependencias instaladas correctamente"

# Copiar el resto del código
COPY . .

EXPOSE 3001

CMD ["npm", "start"]
