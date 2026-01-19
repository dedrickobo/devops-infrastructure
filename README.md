# 🚀 DevOps Infrastructure Template

<div align="center">

![DevOps](https://img.shields.io/badge/DevOps-Infrastructure-blue?style=for-the-badge&logo=ansible)
![Terraform](https://img.shields.io/badge/IaC-Terraform-purple?style=for-the-badge&logo=terraform)
![Docker](https://img.shields.io/badge/Containers-Docker-2496ED?style=for-the-badge&logo=docker)
![Ansible](https://img.shields.io/badge/Config-Ansible-EE0000?style=for-the-badge&logo=ansible)

**A production-ready DevOps infrastructure framework for managing multi-cloud environments**

[Features](#-features) • [Structure](#-structure) • [Quick Start](#-quick-start) • [Usage](#-usage) • [Security](#-security)

</div>

---

## 📋 Overview

This repository provides a comprehensive DevOps infrastructure template designed for managing:
- **Multi-cloud environments** (AWS, Azure, GCP)
- **On-premise infrastructure** (Proxmox, VMware)
- **Container orchestration** (Docker, Kubernetes)
- **Configuration management** (Ansible)
- **Infrastructure as Code** (Terraform)

Built from real-world production experience managing 20+ servers across multiple regions.

## ✨ Features

| Feature | Description |
|---------|-------------|
| 🔐 **Security-First** | Comprehensive `.gitignore` protecting credentials, keys, and sensitive data |
| 📁 **Organized Structure** | Logical separation of keys, credentials, configs, and infrastructure code |
| 🔧 **SSH Management** | Centralized SSH config with jump host support and easy aliasing |
| 📊 **Ansible Ready** | Pre-configured inventory, playbooks, and host variables |
| 🏗️ **Terraform Ready** | Modular structure for infrastructure as code |
| 📜 **Documentation** | Built-in runbooks, instance docs, and operational guides |
| 🛠️ **Utility Scripts** | Helper scripts for common DevOps tasks |

## 📁 Structure

```
devops/
├── 🔐 credentials/          # API keys, tokens (git-ignored)
├── 🔑 keys/                  # SSH private keys (git-ignored)
├── 🖥️ instances/             # Server inventory & documentation
│   ├── dev/                 # Development instances
│   └── prod/                # Production instances
├── 🏗️ terraform/             # Infrastructure as Code
│   ├── modules/             # Reusable Terraform modules
│   └── environments/        # Environment-specific configs
├── 📦 ansible/               # Configuration Management
│   ├── inventory/           # Host inventory
│   │   ├── hosts.yml        # All hosts
│   │   ├── group_vars/      # Group variables
│   │   └── host_vars/       # Host-specific variables
│   └── playbooks/           # Automation playbooks
├── 🐳 docker/                # Docker configurations
├── 📜 scripts/               # Utility scripts
├── ⚙️ configs/               # Service configurations
├── 📚 docs/                  # Documentation & runbooks
├── 💾 backups/               # Backup scripts & policies
├── ssh_config               # Centralized SSH configuration
└── .env.example             # Environment template
```

## 🚀 Quick Start

### 1. Clone and Setup

```bash
git clone https://github.com/dedrickobo/devops-infrastructure.git
cd devops-infrastructure

# Copy environment template
cp .env.example .env

# Add your SSH keys to keys/
cp ~/.ssh/your-key.pem keys/

# Set proper permissions
chmod 400 keys/*.pem
```

### 2. Configure SSH

```bash
# Include in your SSH config
echo "Include ~/path/to/devops/ssh_config" >> ~/.ssh/config

# Now connect using aliases
ssh prod-app-01
ssh staging-db
```

### 3. Setup Ansible

```bash
cd ansible

# Test connectivity
ansible all -m ping

# Run a playbook
ansible-playbook playbooks/gather-info.yml
```

## 📖 Usage

### SSH Quick Access

```bash
# Connect to servers using aliases
ssh monitor              # Monitoring server
ssh prod-app-01          # Production app server
ssh staging-db           # Staging database

# Run command on remote
ssh prod-app-01 'docker ps'
```

### Ansible Playbooks

```bash
cd ansible

# Check system info across all servers
ansible-playbook playbooks/gather-info.yml

# Manage Docker containers
ansible-playbook playbooks/docker-manage.yml -e "action=status"
ansible-playbook playbooks/docker-manage.yml -e "action=restart container=nginx"

# System updates
ansible-playbook playbooks/update-system.yml

# Backup configurations
ansible-playbook playbooks/backup-monitor.yml
```

### Utility Scripts

```bash
# SSH connection helper
./scripts/connect.sh prod-app-01

# Push config to remote
./scripts/push-config.sh prod-app-01 configs/nginx.conf /etc/nginx/

# Pull config from remote  
./scripts/pull-config.sh prod-app-01 /etc/nginx/nginx.conf configs/

# Run command on multiple servers
./scripts/run-on.sh "prod-app-01,prod-app-02" "docker ps"
```

## 🔐 Security

### Protected Files (Never Committed)

| Pattern | Description |
|---------|-------------|
| `*.pem`, `*.key` | Private keys |
| `credentials/` | API credentials |
| `.env`, `.env.*` | Environment files |
| `*.tfstate` | Terraform state |
| `*vault.yml` | Ansible vault files |

### Best Practices

1. **Use SSH Keys** - Never commit passwords
2. **Ansible Vault** - Encrypt sensitive variables
3. **Rotate Credentials** - Regular key rotation
4. **Least Privilege** - Minimal required access
5. **Audit Access** - Log and monitor

## 🏗️ Infrastructure Examples

### Multi-Region AWS Setup

```yaml
# ansible/inventory/hosts.yml
production:
  children:
    aws_sydney:
      hosts:
        prod-app-01:
        prod-app-02:
    aws_singapore:
      hosts:
        prod-sg-01:
    aws_tokyo:
      hosts:
        staging-app:
        staging-db:
```

### Monitoring Stack

```yaml
# Grafana LGTM Stack
services:
  - grafana      # Visualization
  - loki         # Log aggregation
  - tempo        # Distributed tracing
  - mimir        # Metrics storage
  - promtail     # Log collection
  - otelcol      # OpenTelemetry Collector
```

## 📊 Service Inventory

| Category | Services |
|----------|----------|
| **Monitoring** | Grafana, Prometheus, Loki, Tempo, Mimir |
| **CI/CD** | Jenkins, GitHub Actions |
| **Container Registry** | Harbor, Docker Hub |
| **Secrets** | HashiCorp Vault, AWS Secrets Manager |
| **Identity** | Keycloak, Auth0 |
| **Databases** | PostgreSQL, MongoDB, Redis |

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

<div align="center">

**Built with ❤️ by Dedrick for the DevOps community**

[![GitHub](https://img.shields.io/badge/GitHub-dedrickobo-181717?style=flat-square&logo=github)](https://github.com/dedrickobo)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect-0A66C2?style=flat-square&logo=linkedin)](https://linkedin.com/in/dedrickobo)

</div>
