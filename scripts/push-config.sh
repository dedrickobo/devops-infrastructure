#!/usr/bin/env bash
set -euo pipefail

# =============================================================================
# Push Configuration to Remote Instance
# Syncs config files to remote servers
# Usage: ./scripts/push-config.sh <instance> <local-file> <remote-path>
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
    echo -e "${BLUE}Push Configuration to Remote Instance${NC}"
    echo ""
    echo "Usage: $0 <instance> <local-file> <remote-path>"
    echo ""
    echo "Examples:"
    echo "  $0 prod-web-01 configs/nginx-prod.conf /etc/nginx/nginx.conf"
    echo "  $0 prod-web-01 docker/compose/prod/ /opt/docker/"
    echo ""
    echo "Options:"
    echo "  --dry-run    Show what would be transferred"
    echo ""
    exit 0
}

push_config() {
    local instance="$1"
    local local_path="$2"
    local remote_path="$3"
    local dry_run="${4:-}"

    # Resolve relative paths
    if [[ ! "$local_path" = /* ]]; then
        local_path="$DEVOPS_DIR/$local_path"
    fi

    if [[ ! -e "$local_path" ]]; then
        echo -e "${RED}Error: Local path does not exist: $local_path${NC}"
        exit 1
    fi

    echo -e "${BLUE}Pushing config to $instance${NC}"
    echo "  Local:  $local_path"
    echo "  Remote: $remote_path"
    echo ""

    local rsync_opts="-avz --progress"
    if [[ "$dry_run" == "--dry-run" ]]; then
        rsync_opts="$rsync_opts --dry-run"
        echo -e "${YELLOW}[DRY RUN]${NC}"
    fi

    rsync $rsync_opts -e "ssh -F $SSH_CONFIG" "$local_path" "${instance}:${remote_path}"

    if [[ "$dry_run" != "--dry-run" ]]; then
        echo -e "${GREEN}✓ Config pushed successfully${NC}"
    fi
}

# Parse arguments
if [[ $# -lt 3 ]]; then
    usage
fi

dry_run=""
if [[ "$1" == "--dry-run" ]]; then
    dry_run="--dry-run"
    shift
fi

push_config "$1" "$2" "$3" "$dry_run"
