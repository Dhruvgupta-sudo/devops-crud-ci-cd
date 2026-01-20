# Use slim image
FROM node:18-alpine

# Security: non-root user
RUN addgroup -S appgroup && adduser -S appuser -G appgroup

WORKDIR /app

COPY src/package*.json ./
RUN npm install

COPY src .

USER appuser

EXPOSE 5000

CMD ["node","server.js"]
