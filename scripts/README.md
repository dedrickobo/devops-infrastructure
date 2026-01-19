# Utility Scripts

Automation scripts for common DevOps tasks.

## Structure

```
scripts/
├── backup/               # Backup scripts
├── deploy/               # Deployment scripts
├── maintenance/          # Maintenance utilities
├── monitoring/           # Monitoring helpers
└── setup/                # Initial setup scripts
```

## Naming Convention

```
<action>-<target>.<extension>
```

### Examples
- `backup-database.sh`
- `deploy-app.sh`
- `rotate-logs.py`
- `health-check.sh`

## Script Template (Bash)

```bash
#!/usr/bin/env bash
set -euo pipefail

# =============================================================================
# Script: <script-name>.sh
# Description: <what this script does>
# Usage: ./<script-name>.sh [options]
# =============================================================================

# Configuration
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_FILE="/var/log/script.log"

# Functions
log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $*" | tee -a "$LOG_FILE"
}

usage() {
    echo "Usage: $0 [options]"
    echo "Options:"
    echo "  -h, --help     Show this help message"
    exit 1
}

# Main
main() {
    log "Starting script..."
    # Your code here
    log "Script completed."
}

# Parse arguments
while [[ $# -gt 0 ]]; do
    case "$1" in
        -h|--help) usage ;;
        *) echo "Unknown option: $1"; usage ;;
    esac
done

main "$@"
```

## Best Practices

1. **Use `set -euo pipefail`** - Fail fast on errors
2. **Add logging** - Log important actions
3. **Document usage** - Include help text
4. **Idempotent** - Scripts should be safe to run multiple times
5. **Test first** - Use dry-run modes when available
