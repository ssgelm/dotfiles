#!/bin/sh
# Press the paste shortcut of the focused window, for the emoji and clipboard pickers
sleep 0.2  # let the focus return from the picker

# app_id for Wayland windows, class for Xwayland ones
app=$(swaymsg -t get_tree | jq -r '.. | objects | select(.focused? == true)
    | .app_id // .window_properties.class // empty')

# Numbers are keycodes from linux/input-event-codes.h, :1 is press, :0 is release
case "$app" in
    # Terminals: Ctrl+Shift+V
    com.mitchellh.ghostty|foot|Alacritty) exec ydotool key 29:1 42:1 47:1 47:0 42:0 29:0 ;;
    # Everything else: Ctrl+V
    *) exec ydotool key 29:1 47:1 47:0 29:0 ;;
esac
