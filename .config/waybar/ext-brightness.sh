#!/bin/bash

brightness=$(ddcutil getvcp 10 2>/dev/null | grep -oP 'current value\s*=\s*\K[0-9]+')

if [ -z "$brightness" ]; then
    printf '{"text":""}\n'
    exit 0
fi

icons=("" "" "" "" "" "" "" "" "")

index=$((brightness * 8 / 100))
icon="${icons[$index]}"

printf '{"text":"%s%% %s"}\n' "$brightness" "$icon"
