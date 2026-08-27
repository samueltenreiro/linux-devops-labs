#!/usr/bin/env bash
set -euo pipefail

echo "=========================================="
echo "       LINUX SYSTEM REPORT"
echo "       $(date)"
echo "=========================================="

echo ""
echo "--- Hostname & OS ---"
hostnamectl 2>/dev/null || {
  echo "Hostname: $(hostname)"
  cat /etc/os-release 2>/dev/null | grep -E "^(NAME|VERSION)=" || true
}

echo ""
echo "--- Uptime ---"
uptime

echo ""
echo "--- CPU ---"
lscpu 2>/dev/null | grep -E "Model name|CPU\(s\)|Thread|Core" || nproc

echo ""
echo "--- Memory ---"
free -h

echo ""
echo "--- Disk ---"
df -hT | grep -E "Filesystem|/dev/"

echo ""
echo "--- Top memory processes ---"
ps aux --sort=-%mem | head -n 6

echo ""
echo "--- Logged in users ---"
who

echo ""
echo "--- Last logins ---"
last -n 5 2>/dev/null || true

echo ""
echo "--- Network interfaces ---"
ip -br addr 2>/dev/null || ifconfig 2>/dev/null || true

echo ""
echo "=========================================="
