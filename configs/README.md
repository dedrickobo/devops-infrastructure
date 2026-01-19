# Configuration Files

Application and service configuration templates.

## Structure

```
configs/
├── nginx/                # Nginx configurations
├── ssl/                  # SSL/TLS settings
├── monitoring/           # Prometheus, Grafana configs
└── services/             # Other service configs
```

## Naming Convention

```
<service>-<environment>.conf
```

### Examples
- `nginx-prod.conf`
- `prometheus-staging.yml`
- `grafana-dashboards.json`

## Best Practices

1. **Templates** - Use `.template` or `.example` suffixes for examples
2. **Environment Variables** - Reference env vars instead of hardcoding
3. **Version Control** - Commit configs but NOT secrets
4. **Validation** - Test configs before deploying

## Nginx Example

```nginx
# nginx-prod.conf
server {
    listen 80;
    server_name example.com;
    return 301 https://$server_name$request_uri;
}

server {
    listen 443 ssl http2;
    server_name example.com;

    ssl_certificate /etc/ssl/certs/example.com.crt;
    ssl_certificate_key /etc/ssl/private/example.com.key;

    location / {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
    }
}
```
