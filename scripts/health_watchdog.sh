#!/usr/bin/env bash
# Health watchdog for MRV services
# Runs via cron/systemd timer

set -euo pipefail

LOG_DIR="$HOME/logs/watchdog"
mkdir -p "$LOG_DIR"
LOG="$LOG_DIR/watchdog_$(date +%Y-%m-%d).log"
ts="$(date '+%Y-%m-%d %H:%M:%S')"

# Check service health
check_service() {
    local service=$1
    if ! systemctl --user is-active --quiet "$service"; then
        echo "[$ts] $service DOWN — restarting" >> "$LOG"
        systemctl --user restart "$service" 2>&1 >> "$LOG" || true
        return 1
    fi
    return 0
}

# Main checks
check_service "mrv-scraper"
check_service "mrv-bridge"
check_service "mrv-evo-poller"

echo "[$ts] watchdog OK" >> "$LOG"
