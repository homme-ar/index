# homme-ar/index

Landing page for [homme.ar](https://homme.ar), served by nginx.

## Overview

Static HTML page with assets, packaged into a Docker image based on `nginxinc/nginx-unprivileged:alpine-slim` and published to GitHub Container Registry on every push to `main`.

## Structure

```
├── .github/workflows/docker.yml  # CI: build and push to ghcr.io
├── config/
│   └── default.conf              # nginx server config
├── web/
│   ├── index.html
│   └── assets/                   # images and icons
└── Dockerfile
```

## Image

```
ghcr.io/homme-ar/index:latest
```

Built automatically on every push to `main`. Also tagged with the commit SHA (`sha-<commit>`).

## Local build

```bash
docker build -t index .
docker run --rm -p 8080:8080 index
```

## Deployment

Deployed to Kubernetes via [homme-ar/infra](https://github.com/homme-ar/infra). The deployment manifest references `ghcr.io/homme-ar/index:latest`.
