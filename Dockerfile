
# Stage 1: Build the application
From node:20-alpine as builder
WORKDIR /app
COPY package*.json ./
RUN npm ci 
COPY . .



# Stage 2: Run the application (Production environment)
FROM node:20-alpine
WORKDIR /app
ENV NODE_ENV=production
COPY --from=builder /app/package*.json ./
COPY --from=builder /app/node_modules ./node_modules
COPY --from=builder /app/. .

EXPOSE 3000
CMD ["node", "index.js"]

