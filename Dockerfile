# === Build Stage ===
FROM node:20-alpine AS build

WORKDIR /app

# Install dependencies required for build
RUN apk add --no-cache git python3 make g++

# Copy project files
COPY . .

# Install Node.js dependencies
RUN npm ci

# Build the front-end
RUN npm run build

# === Production Stage ===
FROM node:20-alpine

WORKDIR /app

# Copy built files from build stage
COPY --from=build /app .

# Expose port
EXPOSE 3001

# Start Uptime Kuma
CMD ["node", "server/server.js"]
