#!/usr/bin/env bash
set -euo pipefail

echo "=== Top 10 processes by CPU ==="
ps aux --sort=-%cpu | head -n 11

echo ""
echo "=== Top 10 processes by Memory ==="
ps aux --sort=-%mem | head -n 11

echo ""
echo "=== Process count ==="
echo "Total processes: $(ps aux | wc -l)"

echo ""
echo "=== Listening ports (TCP) ==="
if command -v ss &>/dev/null; then
  ss -tlnp 2>/dev/null || ss -tln
else
  netstat -tlnp 2>/dev/null || netstat -tln
fi

echo ""
echo "=== Zombie processes ==="
ps aux | awk '$8=="Z" {print}' || echo "No zombie processes found"
