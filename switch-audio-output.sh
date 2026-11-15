options=$(pactl list short sinks | awk '{print $2 " [" $NF "]"}')

line_count=$(echo "$options" | wc -l)

chosen="$(echo "$options" | \
    rofi -dmenu -p "Audio output" -location 3 -yoffset 40 -l "$line_count" \
    -hover-select -theme gruvbox-dark-soft \
    -theme-str 'window { width: 920px; }' \
    -me-select-entry '' -me-accept-entry 'MousePrimary')"

if [ -n "$chosen" ]; then
    sink_name=$(echo "$chosen" | awk '{print $1}')
    pactl set-default-sink "$sink_name"
fi
