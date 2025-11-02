#!/usr/bin/env bash
set -euo pipefail

echo "=== Healthcheck $(date) ==="
echo "[Disk]"
df -h | awk 'NR==1 || $5+0 > 80 {print}'
echo
echo "[Memory]"
free -h 2>/dev/null || vm_stat 2>/dev/null || echo "mem cmd not available"
echo
echo "[Top CPU]"
ps aux --sort=-%cpu | head -n 5 2>/dev/null || echo "ps not available"
