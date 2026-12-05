#!/bin/bash

# ================= НАСТРОЙКИ =================
X_COORD=611
Y_COORD=27
MAX_HOLD_SECONDS=30   # Сколько секунд запомненный цвет может висеть без изменений
# =============================================

human_sleep() {
    local min=$1
    local max=$2
    local sleep_time
    sleep_time=$(awk -v min="$min" -v max="$max" 'BEGIN{srand(); print min+rand()*(max-min)}')
    sleep "$sleep_time"
}

press_key_human() {
    local key=$1
    xdotool keydown "$key" 2>/dev/null
    human_sleep 0.05 0.12
    xdotool keyup "$key" 2>/dev/null
}

get_pixel_hex() {
    maim -g 1x1+"${X_COORD}"+"${Y_COORD}" /tmp/pixel.png 2>/dev/null || return 1
    convert /tmp/pixel.png -depth 8 txt: 2>/dev/null | awk 'NR==2 {print $3}' | cut -c1-7
}

sleep 3

INITIAL_HEX=$(get_pixel_hex)
TARGET_HEX="${INITIAL_HEX,,}"

SAME_START=0
ESC_PRESSED=0

while true; do
    CURRENT_HEX=$(get_pixel_hex)
    CURRENT_HEX="${CURRENT_HEX,,}"
    NOW=$(date +%s)

    if [ -n "$CURRENT_HEX" ] && [ "${CURRENT_HEX}" == "${TARGET_HEX}" ]; then
        # Запомненный цвет висит — считаем время
        if [ "$SAME_START" -eq 0 ]; then
            SAME_START=$NOW
            ESC_PRESSED=0
        elif [ "$ESC_PRESSED" -eq 0 ] && [ $((NOW - SAME_START)) -ge "$MAX_HOLD_SECONDS" ]; then
            press_key_human "Escape"
            ESC_PRESSED=1
        fi
    elif [ -n "$CURRENT_HEX" ]; then
        # Цвет изменился — сбрасываем таймер Esc и делаем ваши действия
        SAME_START=0
        ESC_PRESSED=0

        press_key_human "2"
        human_sleep 0.4 0.8
        press_key_human "grave"
        human_sleep 0.25 0.5
        press_key_human "grave"
    fi

    human_sleep 0.8 1.3
done