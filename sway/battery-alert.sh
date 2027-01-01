#!/bin/sh
# Notify once when the battery drops to 15% and again at 5%
battery=${BATTERY:-/sys/class/power_supply/BAT0}
[ -r "$battery/capacity" ] || exit 0

# One copy only, also when sway is reloaded
exec 9> "$XDG_RUNTIME_DIR/battery-alert.lock"
flock -n 9 || exit 0

last=100
while swaymsg -t get_version > /dev/null 2>&1; do  # stop when sway does
    now=$(cat "$battery/capacity")
    if [ "$(cat "$battery/status")" != Discharging ]; then
        now=100
    else
        for level in 5 15; do
            if [ "$now" -le $level ] && [ "$last" -gt $level ]; then
                dunstify -u critical -i battery-caution -h string:x-dunst-stack-tag:battery \
                    "Battery low" "$now% remaining, plug in soon."
                break
            fi
        done
    fi
    last=$now
    sleep "${INTERVAL:-60}" 9>&-
done
