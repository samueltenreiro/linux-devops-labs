#!/usr/bin/env bash
set -euo pipefail

LOG_DIR="${HOME}/logs"
mkdir -p "$LOG_DIR"
LOG_FILE="$LOG_DIR/cron_example_$(date +%Y%m%d).log"

{
  echo "=== Cron job started at $(date) ==="
  echo "Hostname: $(hostname)"
  echo "Disk usage:"
  df -h / | tail -1
  echo "Memory:"
  free -h | grep Mem
  echo "=== Cron job finished ==="
} >> "$LOG_FILE" 2>&1

echo "Log written to $LOG_FILE"
