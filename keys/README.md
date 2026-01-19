# SSH Keys & Certificates

Store SSH private keys, certificates, and related cryptographic material here.

## ⚠️ Security Notice

**This directory is git-ignored.** Private keys will NOT be committed to version control.

## Naming Convention

```
<service>-<environment>-<purpose>.pem
```

### Examples
- `aws-prod-bastion.pem`
- `azure-dev-vm.pem`
- `github-deploy.key`
- `ssl-wildcard-2024.crt`

## File Permissions

Always set restrictive permissions on private keys:

```bash
chmod 400 *.pem
chmod 400 id_*
chmod 600 *.key
```

## SSH Config Integration

Add entries to `~/.ssh/config` for easier access:

```ssh-config
Host bastion-prod
    HostName bastion.example.com
    User ubuntu
    IdentityFile ~/dev/devops/keys/aws-prod-bastion.pem
    IdentitiesOnly yes
```

## Key Types

| Extension | Purpose |
|-----------|---------|
| `.pem` | AWS EC2 keys, general certificates |
| `.key` | Private keys (various) |
| `.pub` | Public keys |
| `.crt` | SSL/TLS certificates |
| `.p12/.pfx` | PKCS#12 bundles (key + cert) |

## Best Practices

1. **Never share private keys** - Generate new keys per user/service
2. **Rotate regularly** - Replace keys periodically
3. **Use passphrases** - Protect keys with strong passphrases
4. **Audit usage** - Track which keys have access to what
