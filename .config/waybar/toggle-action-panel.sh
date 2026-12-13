#!/usr/bin/env bash

if eww active-windows | grep -q "action-panel:"; then
  eww close action-panel action-panel-closer
  exit 0
fi

MONITOR_ID=$(hyprctl activeworkspace -j | jq .monitorID)
SENSORS_OUT=$(sensors)

CPU_TEMP=$(echo "$SENSORS_OUT" | awk '/Package id 0:/ {print $4}' | tr -d '+')
NVME_TEMP=$(echo "$SENSORS_OUT" | awk '/Composite:/ {print $2}' | tr -d '+')
WIFI_TEMP=$(echo "$SENSORS_OUT" | awk '/iwlwifi_1-virtual-0/,/^$/ {if ($1 == "temp1:") print $2}' | tr -d '+')

eww update \
  current_profile="$(powerprofilesctl get)" \
  cpu_temp="${CPU_TEMP:-N/A}" \
  nvme_temp="${NVME_TEMP:-N/A}" \
  wifi_temp="${WIFI_TEMP:-N/A}"

eww open-many action-panel-closer action-panel --arg "screen=$MONITOR_ID"
