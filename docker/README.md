# Docker Configurations

Docker images, compose files, and container configurations.

## Structure

```
docker/
├── compose/              # Docker Compose files
│   ├── dev/
│   ├── staging/
│   └── prod/
├── images/               # Custom Dockerfiles
│   └── <service>/
│       └── Dockerfile
└── registry/             # Private registry configs
```

## Common Commands

```bash
# Build and start
docker-compose -f compose/dev/docker-compose.yml up -d --build

# View logs
docker-compose -f compose/dev/docker-compose.yml logs -f

# Stop services
docker-compose -f compose/dev/docker-compose.yml down

# Clean up
docker system prune -af
```

## Compose File Template

```yaml
# docker-compose.yml
version: '3.8'

services:
  app:
    build:
      context: ../../images/app
      dockerfile: Dockerfile
    ports:
      - "8080:8080"
    environment:
      - NODE_ENV=development
    volumes:
      - app-data:/data
    networks:
      - app-network
    restart: unless-stopped

networks:
  app-network:
    driver: bridge

volumes:
  app-data:
```

## Dockerfile Best Practices

1. **Multi-stage builds** - Reduce final image size
2. **Non-root user** - Run containers as non-root
3. **Layer optimization** - Order layers by change frequency
4. **Specific tags** - Avoid `:latest`, use specific versions
5. **.dockerignore** - Exclude unnecessary files
