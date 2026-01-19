#!/usr/bin/env bash
set -euo pipefail

# =============================================================================
# SSH Connection Helper
# Quickly connect to instances defined in instances/ or ssh_config
# Usage: ./scripts/connect.sh [instance-name] [command]
# =============================================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEVOPS_DIR="$(dirname "$SCRIPT_DIR")"
SSH_CONFIG="$DEVOPS_DIR/ssh_config"
INSTANCES_DIR="$DEVOPS_DIR/instances"

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

usage() {
    echo -e "${BLUE}DevOps SSH Connection Helper${NC}"
    echo ""
    echo "Usage: $0 [options] <instance> [command]"
    echo ""
    echo "Options:"
    echo "  -l, --list       List all configured instances"
    echo "  -h, --help       Show this help message"
    echo ""
    echo "Examples:"
    echo "  $0 prod-web-01                    # SSH into prod-web-01"
    echo "  $0 prod-web-01 'docker ps'        # Run command on prod-web-01"
    echo "  $0 -l                             # List all instances"
    echo ""
    exit 0
}

list_instances() {
    echo -e "${BLUE}=== Configured SSH Hosts ===${NC}"
    if [[ -f "$SSH_CONFIG" ]]; then
        grep "^Host " "$SSH_CONFIG" | grep -v "Host \*" | awk '{print "  " $2}' | sort
    else
        echo -e "${YELLOW}  No ssh_config found${NC}"
    fi
    echo ""
    
    echo -e "${BLUE}=== Instance Files ===${NC}"
    if [[ -d "$INSTANCES_DIR" ]]; then
        find "$INSTANCES_DIR" -name "*.yml" -o -name "*.yaml" -o -name "*.md" 2>/dev/null | while read -r file; do
            echo "  $(basename "$file")"
        done
    else
        echo -e "${YELLOW}  No instance files found${NC}"
    fi
}

connect() {
    local instance="$1"
    local command="${2:-}"
    
    echo -e "${GREEN}Connecting to ${instance}...${NC}"
    
    if [[ -n "$command" ]]; then
        ssh -F "$SSH_CONFIG" "$instance" "$command"
    else
        ssh -F "$SSH_CONFIG" "$instance"
    fi
}

# Parse arguments
if [[ $# -eq 0 ]]; then
    usage
fi

case "$1" in
    -h|--help)
        usage
        ;;
    -l|--list)
        list_instances
        ;;
    *)
        connect "$@"
        ;;
esac
