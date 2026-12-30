# Build frontend with Node/Vite
FROM node:22-slim AS frontend-build

WORKDIR /app

COPY website/package*.json ./

RUN npm ci

COPY website ./

RUN npm run build

