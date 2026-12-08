FROM node:22-alpine AS build

WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci

COPY . .

ARG API_BASE_URL2=http://localhost:8080/api
ENV API_BASE_URL2=${API_BASE_URL2}
RUN npm run build

FROM node:22-alpine AS runtime

WORKDIR /app
ENV NODE_ENV=production
ENV PORT=4000

COPY package.json package-lock.json ./
RUN npm ci --omit=dev && npm cache clean --force

COPY --from=build /app/dist/proyecto_servidor/server ./server
COPY --from=build /app/dist/proyecto_servidor/browser ./browser

EXPOSE 4000

CMD ["node", "server/server.mjs"]
