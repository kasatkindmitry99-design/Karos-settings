#!/bin/bash

TARGET_NAME="$1"

if [ -z "$TARGET_NAME" ]; then
    echo "Usage: $0 <script_name>"
    exit 1
fi

SCRIPT_PATH="$HOME/$TARGET_NAME"

# Ищем только процессы целевого скрипта, исключая сам toggle.sh
PIDS=$(pgrep -f "$SCRIPT_PATH" | grep -v "^$$\$")

if [ -n "$PIDS" ]; then
    kill -15 $PIDS
else
    if [[ "$SCRIPT_PATH" == *.sh ]]; then
        bash "$SCRIPT_PATH" &
    else
        "$SCRIPT_PATH" &
    fi
fi
