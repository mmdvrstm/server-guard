#!/bin/bash
set -euo pipefail

SOURCE_DIR="/etc/nginx"

BACKUP_DIR="/home/ubuntu/server-guard/backups/nginx"

LOG_DIR="/home/ubuntu/server-guard/logs"

LOG_FILE="$LOG_DIR/backup.log"

mkdir -p "$BACKUP_DIR" "$LOG_DIR"

DATE=$(date "+%F-%H_%M_%S")

ARCHIVE="$BACKUP_DIR/nginx-$DATE.tar.gz"

KEEP=5

log() {
    echo "[$(date "+%F %T")] $1" >> "$LOG_FILE"
}

log "Starting backup of $SOURCE_DIR"

tar -czf "$ARCHIVE" "$SOURCE_DIR" >> "$LOG_FILE" 2>&1

log "Backup of $SOURCE_DIR done in $ARCHIVE"

for f in $(ls -1t "$BACKUP_DIR" | tail -n "+$((KEEP + 1))"); do
    log "Deleting old backup: $f"
    rm "$BACKUP_DIR/$f"
done

