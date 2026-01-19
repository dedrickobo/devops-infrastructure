# AWS Production Instances

## Quick Reference

| Alias | IP | Region | Purpose |
|-------|-----|--------|---------|
| `prod-app-01` | 10.0.1.10 | Sydney | Application Server 1 |
| `prod-app-02` | 10.0.1.11 | Sydney | Application Server 2 |
| `prod-db-01` | 10.0.2.10 | Sydney | Database Server |
| `prod-sg-01` | 10.0.3.10 | Singapore | Singapore Node |
| `staging-app` | 10.1.1.10 | Tokyo | Staging Application |
| `staging-db` | 10.1.2.10 | Tokyo | Staging Database |

## Quick Connect

```bash
ssh prod-app-01      # Sydney app server 1
ssh prod-app-02      # Sydney app server 2
ssh prod-db-01       # Sydney database
ssh prod-sg-01       # Singapore
ssh staging-app      # Tokyo staging
```

## Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                        AWS Cloud                            │
├─────────────────┬─────────────────┬─────────────────────────┤
│   ap-southeast-2│   ap-southeast-1│      ap-northeast-1     │
│     (Sydney)    │   (Singapore)   │        (Tokyo)          │
├─────────────────┼─────────────────┼─────────────────────────┤
│  ┌───────────┐  │  ┌───────────┐  │  ┌───────────────────┐  │
│  │prod-app-01│  │  │prod-sg-01 │  │  │   staging-app     │  │
│  │prod-app-02│  │  └───────────┘  │  │   staging-db      │  │
│  │prod-db-01 │  │                 │  └───────────────────┘  │
│  └───────────┘  │                 │                         │
└─────────────────┴─────────────────┴─────────────────────────┘
```

## Instance Details

### prod-app-01 (Sydney)
- **Type**: t3.medium
- **vCPUs**: 2
- **Memory**: 4 GB
- **Storage**: 50 GB gp3
- **Services**: Docker, Nginx, Application

### prod-db-01 (Sydney)
- **Type**: r5.large
- **vCPUs**: 2
- **Memory**: 16 GB
- **Storage**: 200 GB gp3
- **Services**: PostgreSQL, Redis
