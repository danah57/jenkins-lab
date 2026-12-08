# Stage 1: Builder
FROM node:22 AS builder

WORKDIR /app

COPY package*.json ./

RUN npm ci --omit=dev

COPY app.js .

# Stage 2: Runtime
FROM node:22-slim

WORKDIR /app

COPY --from=builder /app /app

EXPOSE 3000

CMD ["node", "app.js"]
