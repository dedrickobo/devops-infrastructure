#!/usr/bin/env bash
set -euo pipefail

# =============================================================================
# Run Command on Multiple Instances
# Execute the same command on multiple servers
# Usage: ./scripts/run-on.sh <instance1,instance2,...> <command>
# =============================================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEVOPS_DIR="$(dirname "$SCRIPT_DIR")"
SSH_CONFIG="$DEVOPS_DIR/ssh_config"

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

usage() {
    echo -e "${BLUE}Run Command on Multiple Instances${NC}"
    echo ""
    echo "Usage: $0 <instances> <command>"
    echo ""
    echo "Arguments:"
    echo "  instances    Comma-separated list of instance names"
    echo "  command      Command to run on each instance"
    echo ""
    echo "Examples:"
    echo "  $0 prod-web-01,prod-web-02 'docker ps'"
    echo "  $0 prod-web-01,prod-web-02,prod-web-03 'sudo systemctl restart nginx'"
    echo "  $0 all-prod 'uptime'"
    echo ""
    exit 0
}

run_on_instances() {
    local instances_str="$1"
    local command="$2"
    
    IFS=',' read -ra instances <<< "$instances_str"
    
    echo -e "${BLUE}Running on ${#instances[@]} instance(s):${NC} $command"
    echo ""
    
    local failed=0
    for instance in "${instances[@]}"; do
        instance=$(echo "$instance" | xargs)  # trim whitespace
        echo -e "${CYAN}━━━ $instance ━━━${NC}"
        
        if ssh -F "$SSH_CONFIG" -o ConnectTimeout=10 "$instance" "$command"; then
            echo -e "${GREEN}✓ $instance${NC}"
        else
            echo -e "${RED}✗ $instance (exit code: $?)${NC}"
            ((failed++))
        fi
        echo ""
    done
    
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    if [[ $failed -eq 0 ]]; then
        echo -e "${GREEN}All ${#instances[@]} instance(s) completed successfully${NC}"
    else
        echo -e "${YELLOW}Completed with $failed failure(s)${NC}"
        exit 1
    fi
}

# Parse arguments
if [[ $# -lt 2 ]]; then
    usage
fi

run_on_instances "$1" "$2"
