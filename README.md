# MSOA Catalog service

**Ownership** · Israa Sekkat

Product metadata and pricing, backed by product and pricebook seeds and `catalog.sqlite`. Catalog serves both the original numeric price and the currency-aware v2 schema.

Orders reads the original price endpoint to freeze authoritative prices at checkout. Catalog makes no outgoing service calls and requires no broker.

## Run locally

Use Node.js 24+ and npm. Copy the environment template and set `INTERNAL_KEY` to the output of `openssl rand -hex 32`. Use the same key across one deployment. Each service can start from its own checkout.

```sh
cp .env.example .env
npm ci
npm run start:env
```

In another terminal, check that the process responds.

```sh
curl -fsS http://127.0.0.1:8082/health
```

The [OpenAPI specification](contracts/catalog.openapi.json) documents the service interfaces. Example service route is `GET /products/1`.

## Build and deploy

```sh
docker build -t msoa-catalog:split-local .
docker run --rm --env-file .env -p 127.0.0.1:8082:8082 \
  -v msoa-catalog-data:/data msoa-catalog:split-local
```

The image runs as the non-root Node user. The named volume retains this service’s SQLite data. To publish for LAB6, tag the image under your Docker Hub account and push it. Set `MSOA_CATALOG_IMAGE` in the platform environment to that full tag.

The [Kubernetes Deployment](kubernetes/deployment.yaml) and [ClusterIP Service](kubernetes/service.yaml) are the LAB7 configuration for the team’s single-node demo. The platform runner creates the namespace and credentials and deploys the shared dependencies. Use the platform README for the full checkout workflow.

Source revision · [Maaskk/msoa-ecommerce at e070962](https://github.com/Maaskk/msoa-ecommerce/tree/e0709620a13ad5895b2a9d53760a76800b852d0d)
