#!/bin/bash
set -euo pipefail

DB_NAME="school"

BACKUP_DIR="/home/ubuntu/server-guard/backups/postgres"

LOG_DIR="/home/ubuntu/server-guard/logs"

LOG_FILE="$LOG_DIR/pg-backup.log"

mkdir -p "$BACKUP_DIR" "$LOG_DIR"

DATE=$(date "+%F-%H_%M_%S")

ARCHIVE="$BACKUP_DIR/$DB_NAME-$DATE.sql"

KEEP=5

log() {
    echo "[$(date "+%F %T")] $1" >> "$LOG_FILE"
}

log "Starting backup of $DB_NAME"

sudo -u postgres pg_dump "$DB_NAME" > "$ARCHIVE" 2>> "$LOG_FILE"

log "Backup of $DB_NAME done in $BACKUP_DIR"

for f in $(ls -1t "$BACKUP_DIR" | tail -n "+$((KEEP + 1))"); do
    log "Deleting old backup: $f"
    rm "$BACKUP_DIR/$f"
done

