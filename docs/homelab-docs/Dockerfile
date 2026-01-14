# ===== 1: Build =====
FROM node:20-alpine AS builder
WORKDIR /app

# Copy dependency manifests and install
COPY package.json pnpm-lock.yaml ./
RUN corepack enable && corepack prepare pnpm@10.18.2 --activate
RUN pnpm install --frozen-lockfile

# Copy source and build the Docusaurus site
COPY . .
RUN pnpm run build


# ===== 2: Runtime =====
FROM node:20-alpine
WORKDIR /app

# Setup pnpm globally
RUN corepack enable && corepack prepare pnpm@10.18.2 --activate

# Install serve
RUN npm install -g serve

# Copy built site from builder
COPY --from=builder /app/build ./build

EXPOSE 3010

# Serve with --single flag for SPA routing
CMD ["serve", "-s", "build", "-l", "3010"]