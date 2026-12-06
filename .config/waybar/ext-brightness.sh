#!/bin/bash

brightness=$(ddcutil getvcp 10 | grep -oP 'current value\s*=\s*\K[0-9]+')

icons=("" "" "" "" "" "" "" "" "")

index=$((brightness * 8 / 100))
icon="${icons[$index]}"

printf '{"text":"%s%% %s"}\n' "$brightness" "$icon"
