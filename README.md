# server-guard

Bash scripts that keep a small Linux server healthy: they check services,
restart them if they fail, and make scheduled backups with rotation.
A learning project built on Ubuntu 26.04 (VM).

## What it does

| Script | Schedule | Description |
|---|---|---|
| `healthcheck.sh` | every 5 min | Checks nginx, ssh and cron. Restarts a stopped service and checks it again. |
| `backup.sh` | daily 03:00 | Archives `/etc/nginx` to `backups/nginx/`, keeps the last 5 archives. |
| `pg-backup.sh` | daily 03:30 | Dumps a PostgreSQL database with `pg_dump` to `backups/postgres/`, keeps the last 5. |

All scripts write timestamped logs to `logs/`.

## How it is built

- `set -euo pipefail` in every script: stop on errors and unset variables
- a `log()` function with timestamps
- `mkdir -p` for log and backup folders, so a fresh clone works
- backup rotation with `ls -1t | tail -n +N`
- `.gitignore` keeps logs and backups out of Git
- schedule is stored in `crontab.txt` (install with `crontab crontab.txt`)

## Requirements

Ubuntu, nginx, PostgreSQL, cron, and passwordless `sudo` for the user that runs the scripts.

## Skills practiced

Linux, Bash, systemd, cron, tar, Nginx, PostgreSQL (pg_dump), Git.
