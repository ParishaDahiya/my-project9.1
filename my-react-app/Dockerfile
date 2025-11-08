# ---------- STAGE 1: build ----------
FROM node:20-alpine AS builder
WORKDIR /app

# Install dependencies (cache package.json separately)
COPY package.json package-lock.json* ./
RUN npm ci --silent

# Copy source and build
COPY public ./public
COPY src ./src
RUN npm run build

# ---------- STAGE 2: runtime ----------
FROM nginx:stable-alpine AS runner

# Remove default nginx website
RUN rm -rf /usr/share/nginx/html/*

# Copy nginx config (see nginx.conf below)
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Copy built app from builder stage
COPY --from=builder /app/build /usr/share/nginx/html

# If you want runtime env injection, copy entrypoint and template (optional)
# COPY entrypoint.sh /entrypoint.sh
# COPY env-config.template.js /usr/share/nginx/html/env-config.template.js
# RUN chmod +x /entrypoint.sh
# ENTRYPOINT ["/entrypoint.sh"]
# CMD ["nginx", "-g", "daemon off;"]

# Default command
CMD ["nginx", "-g", "daemon off;"]
