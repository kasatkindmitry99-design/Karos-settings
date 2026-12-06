#!/usr/bin/env bash
set -euo pipefail

MODE=$(sudo /usr/local/bin/toggle-cpufreq.sh)

if [ "$MODE" = "schedutil" ]; then
    paplay /usr/share/sounds/freedesktop/stereo/message.oga >/dev/null 2>&1 &
else
    paplay /usr/share/sounds/freedesktop/stereo/bell.oga >/dev/null 2>&1 &
fi

