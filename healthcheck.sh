#!/bin/bash

set -euo pipefail

LOG_FILE="/home/ubuntu/server-guard/logs/healthcheck.log"
SERVICES="nginx ssh cron"

log() {
    echo "[$(date "+%F %T")] $1" >> "$LOG_FILE"
}

for service in $SERVICES; do
    if systemctl is-active "$service" > /dev/null; then
	log "$service: OK"
    else
	log "#service: STOPPED"
    fi
done
