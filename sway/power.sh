#!/bin/sh
# Power menu. Sleeping locks the screen first, see idle.sh.
choice=$(printf '%s\n' "Lock" "Sleep" "Log out" "Restart" "Shut down" |
    fuzzel --dmenu --hide-prompt --lines=5 --width=16)

case "$choice" in
    "Lock") exec "$(dirname "$0")/lock.sh" ;;
    "Sleep") exec systemctl suspend ;;
    "Log out") exec swaymsg exit ;;
    "Restart") exec systemctl reboot ;;
    "Shut down") exec systemctl poweroff ;;
esac
