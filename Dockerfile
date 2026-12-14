# syntax=docker/dockerfile:1

# ---- Build stage ----
FROM denoland/deno:alpine AS builder
WORKDIR /app

# Copy config first to maximize cache hits
COPY deno.json deno.lock* ./

# Copy scripts and sources
COPY build.ts serve.ts ./
COPY routes ./routes
COPY assets ./assets
COPY components ./components

# Prefetch dependencies and build static site
RUN deno cache build.ts serve.ts && \
    deno run --allow-read --allow-write --allow-run build.ts

# ---- Runtime stage ----
FROM nginx:1.31-alpine
WORKDIR /usr/share/nginx/html

# Pull latest alpine security patches (base image tags lag the repos by days)
RUN apk upgrade --no-cache

# Remove default nginx static assets
RUN rm -rf ./*

# Copy custom nginx configuration
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Copy built static site
COPY --from=builder /app/dist ./

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]

# docker build -t blog .
# docker run --rm -p 8000:80 blog
