# Backups

Backup configurations, scripts, and policies.

## ⚠️ Note

Actual backup data should NOT be stored here. This directory is for:
- Backup scripts
- Backup configurations
- Backup policies documentation

## Structure

```
backups/
├── scripts/              # Backup automation scripts
├── policies/             # Backup retention policies
└── restore/              # Restore procedures
```

## Backup Strategy Template

```markdown
# Backup Policy: <System Name>

## Schedule
- **Full backup**: Weekly (Sunday 02:00)
- **Incremental**: Daily (02:00)

## Retention
- Daily backups: 7 days
- Weekly backups: 4 weeks
- Monthly backups: 12 months

## Storage
- Primary: S3 bucket (same region)
- Secondary: S3 bucket (cross-region)

## Encryption
- At-rest: AES-256
- In-transit: TLS 1.3

## Verification
- Monthly restore test
- Quarterly DR drill
```

## Recommended Tools

- **Databases**: pg_dump, mysqldump, mongodump
- **Files**: rsync, rclone, restic
- **Cloud-native**: AWS Backup, Azure Backup, GCP Snapshots
