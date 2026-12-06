#!/usr/bin/env bash
set -euo pipefail

CURRENT=$(cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor)

if [ "$CURRENT" = "schedutil" ]; then
    NEXT="powersave"
else
    NEXT="schedutil"
fi

echo "$NEXT" | tee /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor > /dev/null
echo "$NEXT"
