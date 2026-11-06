#!/bin/bash
set -euo pipefail

SOURCE_DIR="/etc/nginx"

BACKUP_DIR="/home/ubuntu/server-guard/backups"

LOG_FILE="/home/ubuntu/server-guard/logs/backup.log"

DATE=$(date "+%F-%H_%M_%S")

ARCHIVE="$BACKUP_DIR/nginx-$DATE.tar.gz"

log() {
    echo "[$(date "+%F %T")] $1" >> "$LOG_FILE"
}

log "Starting backup of $SOURCE_DIR"

tar -czf "$ARCHIVE" "$SOURCE_DIR" >> "$LOG_FILE" 2>&1

log "Backup of $SOURCE_DIR done in $ARCHIVE"

