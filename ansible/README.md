# Ansible Configuration Management

Configuration management and automation using Ansible.

## Structure

```
ansible/
├── inventory/            # Host inventories
│   ├── dev/
│   ├── staging/
│   └── prod/
├── playbooks/            # Playbook files
├── roles/                # Reusable roles
├── group_vars/           # Group variables
├── host_vars/            # Host-specific variables
└── ansible.cfg           # Ansible configuration
```

## Quick Start

```bash
# Test connectivity
ansible all -i inventory/dev -m ping

# Run playbook
ansible-playbook -i inventory/dev playbooks/setup.yml

# Run with vault
ansible-playbook -i inventory/prod playbooks/deploy.yml --ask-vault-pass

# Dry run
ansible-playbook -i inventory/dev playbooks/setup.yml --check
```

## Ansible Configuration

Create `ansible.cfg` in this directory:

```ini
[defaults]
inventory = inventory/dev
private_key_file = ../keys/default.pem
remote_user = ubuntu
host_key_checking = False
retry_files_enabled = False

[privilege_escalation]
become = True
become_method = sudo
become_user = root
become_ask_pass = False
```

## Secrets with Ansible Vault

```bash
# Create encrypted file
ansible-vault create group_vars/all/vault.yml

# Edit encrypted file
ansible-vault edit group_vars/all/vault.yml

# Encrypt existing file
ansible-vault encrypt secrets.yml

# Decrypt file
ansible-vault decrypt secrets.yml
```

## Best Practices

1. **Use roles** - Modularize with reusable roles
2. **Encrypt secrets** - Always use Ansible Vault
3. **Idempotency** - Ensure playbooks can run multiple times safely
4. **Tags** - Use tags for selective execution
5. **Testing** - Test with `--check` before applying
