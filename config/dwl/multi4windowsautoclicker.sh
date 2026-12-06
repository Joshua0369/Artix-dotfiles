#!/usr/bin/env bash
# multi4windowsautoclicker.sh - clicks 4 points of a 1920x1080 space,
# pressing z (40ms hold) right after each click, looping forever.
# ydotool --absolute on this setup uses a space ~half the screen size,
# so coordinates are divided by DIV. Tune DIV if the points are slightly off.

export YDOTOOL_SOCKET="${YDOTOOL_SOCKET:-/tmp/.ydotool_socket}"

DIV=2
LEFT_CLICK=0xC0   # down + up in one command
KEY_Z=44          # Linux keycode for z

wait_ms() { sleep "$(awk "BEGIN{print $1/1000}")"; }

click_at() {
    local x=$(( $1 / DIV )) y=$(( $2 / DIV ))
    ydotool mousemove --absolute -x "$x" -y "$y"
    ydotool click "$LEFT_CLICK"
    ydotool key "${KEY_Z}:1"   # z down
    wait_ms 40                 # hold 40ms
    ydotool key "${KEY_Z}:0"   # z up
    wait_ms 20                 # the only 20ms wait left
}

# if stopped mid-press, make sure z is released
trap 'ydotool key "${KEY_Z}:0"; exit 0' INT TERM

while true; do
    click_at 480  270    # Top-Left
    click_at 1440 270    # Top-Right
    click_at 480  810    # Bottom-Left
    click_at 1440 810    # Bottom-Right
done
