#!/bin/bash

# Prints the wide gaps button state for waybar. Only monitors with wide gaps
# rules (see wide-gaps.lua) get a button; empty text hides it on the others.

# The special workspace (magic) is shown on top of the normal one, so it goes first
selector=$(hyprctl monitors -j | jq -r --arg m "$WAYBAR_OUTPUT_NAME" \
    '.[] | select(.name == $m) |
        if .specialWorkspace.name != "" then "s[true]"
        else .activeWorkspace.id | "r[\(.)-\(.)]" end')

# Must be exactly the "workspace" text of a rule in wide-gaps.lua, e.g.
# "m[DP-2] r[2-2] w[t1]". One is enough: a workspace's rules are toggled together.
enabled=$(hyprctl workspacerules -j | jq -r --arg w "m[$WAYBAR_OUTPUT_NAME] $selector w[t1]" \
    '.[] | select(.workspaceString == $w) | .enabled')

# Arrows pointing in: windows are narrowed; pointing out: they fill the screen
case "$enabled" in
    true)  printf '{"text":"󰡌","tooltip":"Wide gaps on this workspace: on (Super+G)"}\n' ;;
    false) printf '{"text":"󰡎","tooltip":"Wide gaps on this workspace: off (Super+G)"}\n' ;;
    *)     printf '{"text":""}\n' ;;
esac
