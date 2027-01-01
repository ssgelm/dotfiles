#!/bin/sh
# Lock after 10 minutes idle and before sleeping. The screen turns off after 10 seconds
# without input while locked, and back on with any input.
lock=$(dirname "$(readlink -f "$0")")/lock.sh
off='swaymsg "output * power off"'
on='swaymsg "output * power on"'

pkill -x swayidle
exec swayidle -w \
    timeout 10 "pgrep -x 'hyprlock|swaylock' && $off" resume "$on" \
    timeout 600 "$lock" \
    timeout 610 "$off" resume "$on" \
    before-sleep "$lock" \
    after-resume "$on" \
    lock "$lock"
