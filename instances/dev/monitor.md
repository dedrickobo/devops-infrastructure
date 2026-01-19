# Monitor Server

## Overview
- **Name**: monitor
- **Environment**: Development
- **Provider**: On-Premise / Cloud
- **OS**: Ubuntu 22.04 LTS

## Network
- **IP Address**: 192.168.1.100
- **FQDN**: monitor.internal

## Access
- **SSH User**: ubuntu
- **SSH Key**: `keys/dev-monitor.pem`
- **SSH Alias**: `monitor`

```bash
ssh monitor
```

## Services

### Observability Stack (LGTM)
| Service | Port | Purpose |
|---------|------|---------|
| Grafana | 3000 | Dashboards & visualization |
| Loki | 3100 | Log aggregation |
| Tempo | - | Distributed tracing |
| Mimir | 9090 | Metrics storage |

### Infrastructure Tools
| Service | Port | Purpose |
|---------|------|---------|
| Uptime Kuma | 3001 | Uptime monitoring |
| Portainer | 9443 | Docker management |
| Jenkins | 8080 | CI/CD |

### Security
| Service | Port | Purpose |
|---------|------|---------|
| Keycloak | 8443 | Identity management |
| Vault | 8200 | Secrets management |

## Systemd Services
- nginx (reverse proxy)
- docker
- openvpn@server
- named (DNS)
- node_exporter
