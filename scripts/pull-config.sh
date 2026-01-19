#!/usr/bin/env bash
set -euo pipefail

# =============================================================================
# Pull Configuration from Remote Instance
# Fetches config files from remote servers for backup/review
# Usage: ./scripts/pull-config.sh <instance> <remote-path> <local-file>
# =============================================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEVOPS_DIR="$(dirname "$SCRIPT_DIR")"
SSH_CONFIG="$DEVOPS_DIR/ssh_config"

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

usage() {
    echo -e "${BLUE}Pull Configuration from Remote Instance${NC}"
    echo ""
    echo "Usage: $0 <instance> <remote-path> <local-file>"
    echo ""
    echo "Examples:"
    echo "  $0 prod-web-01 /etc/nginx/nginx.conf configs/nginx-prod.conf"
    echo "  $0 prod-db-01 /etc/postgresql/ configs/postgres/"
    echo ""
    exit 0
}

pull_config() {
    local instance="$1"
    local remote_path="$2"
    local local_path="$3"

    # Resolve relative paths
    if [[ ! "$local_path" = /* ]]; then
        local_path="$DEVOPS_DIR/$local_path"
    fi

    # Create parent directory if needed
    mkdir -p "$(dirname "$local_path")"

    echo -e "${BLUE}Pulling config from $instance${NC}"
    echo "  Remote: $remote_path"
    echo "  Local:  $local_path"
    echo ""

    rsync -avz --progress -e "ssh -F $SSH_CONFIG" "${instance}:${remote_path}" "$local_path"

    echo -e "${GREEN}✓ Config pulled successfully${NC}"
}

# Parse arguments
if [[ $# -lt 3 ]]; then
    usage
fi

pull_config "$1" "$2" "$3"
