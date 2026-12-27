#!/bin/bash

# Prints the wide gaps button state for waybar. Only monitors with wide gaps
# rules (see wide-gaps.lua) get a button; empty text hides it on the others.

# Must be exactly the "workspace" text of the first rule in wide-gaps.lua, e.g.
# "m[DP-2] w[t1]". One rule is enough, since they are all toggled together.
enabled=$(hyprctl workspacerules -j | jq -r --arg w "m[$WAYBAR_OUTPUT_NAME] w[t1]" \
    '.[] | select(.workspaceString == $w) | .enabled')

# Arrows pointing in: windows are narrowed; pointing out: they fill the screen
case "$enabled" in
    true)  printf '{"text":"󰡌","tooltip":"Wide gaps: on (Super+G)"}\n' ;;
    false) printf '{"text":"󰡎","tooltip":"Wide gaps: off (Super+G)"}\n' ;;
    *)     printf '{"text":""}\n' ;;
esac
