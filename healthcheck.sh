#!/bin/bash

set -euo pipefail

LOG_DIR="/home/ubuntu/server-guard/logs"
LOG_FILE="$LOG_DIR/healthcheck.log"
SERVICES="nginx ssh cron"

mkdir -p "$LOG_DIR"

log() {
    echo "[$(date "+%F %T")] $1" >> "$LOG_FILE"
}

for service in $SERVICES; do
    if systemctl is-active "$service" > /dev/null; then
	log "$service: OK"
    else
	log "$service: STOPPED, RESTARTING"
	sudo systemctl restart "$service" || true
	if systemctl is-active "$service" > /dev/null; then
	    log "$service RESTARTED"
	    log "$service: OK"
	else
	    log "$service: RESTARTING NOT FINISHED"
	fi
    fi
done
