#!/usr/bin/env bash

# Adjust brightness with brightnessctl
brightnessctl set "$1" > /dev/null

# Get current brightness percentage
BRIGHTNESS=$(brightnessctl -m | awk -F, '{print $4}')

# Send notification (replaces previous notification with tag 'brightness', no icon)
notify-send -a "brightness" -h string:x-canonical-private-synchronous:brightness -h "int:value:${BRIGHTNESS%\%}" -t 1500 "Brightness: ${BRIGHTNESS}"
