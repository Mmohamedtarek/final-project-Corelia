# Stage 1: Build frontend
FROM node:22-alpine AS build

WORKDIR /app

# Install dependencies
COPY package.json package-lock.json ./
RUN npm ci

# Copy source and build
COPY . .
RUN npm run build

# Stage 2: Serve with Nginx
FROM nginx:1.27-alpine

# Copy nginx template
COPY nginx.conf.template /etc/nginx/conf.d/default.conf.template

# Copy built frontend
COPY --from=build /app/dist /usr/share/nginx/html

# Create non-root user for reading assets
RUN addgroup -S appgroup && adduser -S appuser -G appgroup && \
    chown -R appuser:appgroup /usr/share/nginx/html /var/cache/nginx /var/log/nginx

# Expose port
EXPOSE 8080

# Healthcheck
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
    CMD wget --no-verbose --tries=1 --spider http://127.0.0.1:8080/ || exit 1

# Use root to run Nginx (PID permissions issue solved)
# Replace env vars in nginx.conf at container startup
CMD sh -c "envsubst '\$API_URL \$AUTH_URL' < /etc/nginx/conf.d/default.conf.template > /etc/nginx/conf.d/default.conf && nginx -g 'daemon off;'"