#!/bin/sh
# Send app-specific keys for a touchpad swipe. Usage: swipe.sh up|down
# Numbers are keycodes from linux/input-event-codes.h, :1 is press, :0 is release.

# app_id for Wayland windows, class for Xwayland ones
app=$(swaymsg -t get_tree | jq -r '.. | objects | select(.focused? == true)
    | .app_id // .window_properties.class // empty')

case "$app:$1" in
    # Slack and Discord: previous/next unread channel (Alt+Shift+Up / Alt+Shift+Down)
    [Ss]lack:up|[Dd]iscord:up)     exec ydotool key 56:1 42:1 103:1 103:0 42:0 56:0 ;;
    [Ss]lack:down|[Dd]iscord:down) exec ydotool key 56:1 42:1 108:1 108:0 42:0 56:0 ;;
    # Everything else: previous/next tab (Ctrl+Shift+Tab / Ctrl+Tab)
    *:up)          exec ydotool key 29:1 42:1 15:1 15:0 42:0 29:0 ;;
    *:down)        exec ydotool key 29:1 15:1 15:0 29:0 ;;
esac
