#!/bin/bash

# ext-brightness.sh      print the brightness of the bar's own monitor
# ext-brightness.sh +|-  change the brightness of the monitor under the cursor
#
# Waybar sets WAYBAR_OUTPUT_NAME for "exec" but not for the scroll commands,
# so those find the monitor from the cursor position.

monitor_under_cursor() {
    hyprctl monitors -j | jq -r --argjson c "$(hyprctl cursorpos -j)" '
        .[]
        | (if .transform % 2 == 1 then [.height, .width] else [.width, .height] end) as [$w, $h]
        | select($c.x >= .x and $c.x < .x + $w / .scale
             and $c.y >= .y and $c.y < .y + $h / .scale)
        | .name'
}

# I2C bus number of a monitor, e.g. HDMI-A-1 -> 2
i2c_bus() {
    local ddc
    ddc=$(readlink -f /sys/class/drm/card*-"$1"/ddc) && echo "${ddc##*/i2c-}"
}

case "$1" in
    +|-)
        bus=$(i2c_bus "$(monitor_under_cursor)")
        # 10 = VCP code for brightness (same on every monitor), 5 = step
        [ -n "$bus" ] && ddcutil --bus "$bus" setvcp 10 "$1" 5
        pkill -RTMIN+1 -x waybar
        exit
        ;;
esac

bus=$(i2c_bus "$WAYBAR_OUTPUT_NAME")
brightness=$([ -n "$bus" ] && ddcutil --bus "$bus" getvcp 10 2>/dev/null | grep -oP 'current value\s*=\s*\K[0-9]+')

if [ -z "$brightness" ]; then
    printf '{"text":""}\n'
    exit 0
fi

icons=("" "" "" "" "" "" "" "" "")

index=$((brightness * 8 / 100))
icon="${icons[$index]}"

printf '{"text":"%s%% %s"}\n' "$brightness" "$icon"
