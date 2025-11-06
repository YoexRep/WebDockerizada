#docker file para la creación de la imagen del front
# Usa la imagen estándar (no Alpine)
FROM node:18  
WORKDIR /app

# Puerto configurable por variable de entorno
ARG FRONT_PORT=3000
ENV PORT=${FRONT_PORT}
ENV FRONT_PORT=${FRONT_PORT}

COPY package*.json ./
RUN npm install
COPY . .
EXPOSE ${FRONT_PORT}
CMD ["npm", "run", "dev", "--", "--hostname", "0.0.0.0"] 