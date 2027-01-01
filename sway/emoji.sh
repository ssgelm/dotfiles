#!/bin/sh
# Pick an emoji and paste it into the focused window. It stays on the clipboard too.
# Pasting works in more apps than typing it with wtype, which has trouble with Electron.

# app_id for Wayland windows, class for Xwayland ones
app=$(swaymsg -t get_tree | jq -r '.. | objects | select(.focused? == true)
    | .app_id // .window_properties.class // empty')

emoji=$(rofimoji --selector fuzzel --action print --skin-tone neutral --prompt "" \
    --selector-args="--placeholder=Emoji... --width=44")
[ -n "$emoji" ] || exit 0  # cancelled

printf %s "$emoji" | wl-copy
sleep 0.2  # let the focus return to the window

# Numbers are keycodes from linux/input-event-codes.h, :1 is press, :0 is release
case "$app" in
    # Terminals: Ctrl+Shift+V
    com.mitchellh.ghostty|foot|Alacritty) exec ydotool key 29:1 42:1 47:1 47:0 42:0 29:0 ;;
    # Everything else: Ctrl+V
    *) exec ydotool key 29:1 47:1 47:0 29:0 ;;
esac
