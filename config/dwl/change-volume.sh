#!/usr/bin/env bash

# Perform volume action
case "$1" in
    raise)
        wpctl set-volume -l 2.0 @DEFAULT_AUDIO_SINK@ "${2:-5%}+"
        ;;
    lower)
        wpctl set-volume @DEFAULT_AUDIO_SINK@ "${2:-5%}-"
        ;;
    mute)
        wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle
        ;;
esac

# Get current volume info
VOLUME_RAW=$(wpctl get-volume @DEFAULT_AUDIO_SINK@)

if echo "$VOLUME_RAW" | grep -q "MUTED"; then
    notify-send -a "volume" -h string:x-canonical-private-synchronous:volume -t 1500 "Volume: Muted"
else
    # Extract decimal volume and convert to integer percentage
    VOL=$(echo "$VOLUME_RAW" | awk '{print int($2 * 100)}')
    notify-send -a "volume" -h string:x-canonical-private-synchronous:volume -h "int:value:${VOL}" -t 1500 "Volume: ${VOL}%"
fi
