#!/bin/bash

# Prints the "M" button state for waybar; it is "active" on the monitor
# (WAYBAR_OUTPUT_NAME, set by waybar) where special:magic is currently open.

SOCKET="$XDG_RUNTIME_DIR/hypr/$HYPRLAND_INSTANCE_SIGNATURE/.socket2.sock"

print_state() {
    local name
    name=$(hyprctl monitors -j | jq -r --arg m "$WAYBAR_OUTPUT_NAME" \
        '.[] | select(.name == $m) | .specialWorkspace.name')

    if [ "$name" = "special:magic" ]; then
        printf '{"text":"M","class":"active"}\n'
    else
        printf '{"text":"M","class":""}\n'
    fi
}

print_state
socat -U - "UNIX-CONNECT:$SOCKET" | while read -r line; do
    case "$line" in
        "activespecial>>"*) print_state ;;
    esac
done
