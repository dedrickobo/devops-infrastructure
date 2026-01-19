# Instances & Inventory

Store instance configurations, server inventory, and VM definitions here.

## Structure

```
instances/
├── inventory.yml          # Ansible-compatible inventory
├── prod/                  # Production instances
├── staging/               # Staging instances
└── dev/                   # Development instances
```

## Inventory Template

```yaml
# inventory.yml
all:
  children:
    production:
      hosts:
        web-prod-01:
          ansible_host: 10.0.1.10
          ansible_user: ubuntu
        db-prod-01:
          ansible_host: 10.0.1.20
          ansible_user: ubuntu
    staging:
      hosts:
        web-staging-01:
          ansible_host: 10.1.1.10
          ansible_user: ubuntu
```

## Instance Documentation Template

For each major instance, create a markdown file:

```markdown
# <instance-name>

## Overview
- **Provider**: AWS / Azure / GCP
- **Region**: us-east-1
- **Type**: t3.medium
- **OS**: Ubuntu 22.04 LTS

## Network
- **Public IP**: x.x.x.x
- **Private IP**: 10.0.x.x
- **Security Groups**: sg-xxxxx

## Access
- **SSH Key**: keys/<keyname>.pem
- **SSH User**: ubuntu
- **SSH Command**: `ssh -i ../keys/<key>.pem ubuntu@<ip>`

## Services
- Docker
- nginx
- etc.

## Notes
<any relevant notes>
```
