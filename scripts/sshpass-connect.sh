#!/usr/bin/env bash
# Quick connect script for password-auth instances
# Usage: ./scripts/sshpass-connect.sh <host>

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CREDS_FILE="$SCRIPT_DIR/../credentials/proxmox-dev.credentials"

HOST="$1"
if [[ -z "$HOST" ]]; then
    echo "Usage: $0 <host>"
    echo "Hosts: malledev, thirdpart, kibana, mall"
    exit 1
fi

# Determine password based on host
case "$HOST" in
    malledev|thirdpart|kibana)
        PASS="Qqazazaz1"
        ;;
    mall)
        PASS="Qq1212120"
        ;;
    *)
        echo "Unknown host: $HOST"
        exit 1
        ;;
esac

# Check if sshpass is installed
if ! command -v sshpass &> /dev/null; then
    echo "sshpass not installed. Install with: brew install hudochenkov/sshpass/sshpass"
    echo "Falling back to regular SSH (will prompt for password)..."
    ssh "$HOST"
else
    sshpass -p "$PASS" ssh "$HOST"
fi
