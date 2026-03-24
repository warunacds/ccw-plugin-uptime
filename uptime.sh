#!/bin/sh
# uptime plugin for ccstatuswidgets
# Reads system uptime and outputs JSON for the status line.

# Consume stdin (plugin protocol requires reading it, but we discard it)
cat > /dev/null

# Detect OS and get uptime in total minutes
case "$(uname -s)" in
  Darwin)
    # macOS: get boot time from sysctl, compute elapsed seconds
    boot_epoch=$(sysctl -n kern.boottime | sed 's/.*sec = \([0-9]*\).*/\1/')
    now_epoch=$(date +%s)
    total_seconds=$((now_epoch - boot_epoch))
    ;;
  Linux)
    # Linux: read /proc/uptime (first field is seconds as float)
    total_seconds=$(awk '{printf "%d", $1}' /proc/uptime)
    ;;
  *)
    # Fallback: try parsing uptime command output
    total_seconds=0
    ;;
esac

total_minutes=$((total_seconds / 60))
days=$((total_minutes / 1440))
remaining=$((total_minutes % 1440))
hours=$((remaining / 60))
minutes=$((remaining % 60))

# Format the display string
if [ "$days" -gt 0 ]; then
  text="${days}d ${hours}h"
elif [ "$hours" -gt 0 ]; then
  text="${hours}h ${minutes}m"
else
  text="${minutes}m"
fi

printf '{"text":"\342\254\206 %s","color":"dim"}\n' "$text"
