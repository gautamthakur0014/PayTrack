FROM node:20-alpine AS deps
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --omit=dev

FROM node:20-alpine AS runtime
ENV NODE_ENV=production
WORKDIR /app

RUN apk upgrade --no-cache \
    && rm -rf /usr/local/lib/node_modules/npm \
              /usr/local/bin/npm \
              /usr/local/bin/npx

COPY --from=deps /app/node_modules ./node_modules
COPY package.json ./
COPY src ./src


RUN mkdir -p /app/logs && chown -R node:node /app

USER node

EXPOSE 5000


CMD ["node", "src/index.js"]
