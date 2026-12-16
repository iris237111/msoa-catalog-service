FROM node:24-bookworm-slim
WORKDIR /app

COPY package.json package-lock.json ./

ENV NODE_ENV=production
COPY backend/shared/ backend/shared/
COPY backend/infrastructure/registration.mjs backend/infrastructure/registration.mjs
COPY backend/seed/products.json backend/seed/products.json
COPY backend/seed/pricebook.json backend/seed/pricebook.json
COPY backend/services/catalog/index.mjs backend/services/catalog/index.mjs

RUN mkdir -p /data && chown node:node /data
ENV HOST=0.0.0.0 DATA_DIR=/data
USER node
EXPOSE 8082
CMD ["node", "backend/services/catalog/index.mjs"]
