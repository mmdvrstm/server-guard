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
