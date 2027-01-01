#!/bin/sh
# Clipboard history. Usage: clipboard.sh watch|pick|wipe
# It is kept in memory, so it is gone after a reboot. cliphist leaves out anything that the
# source app marks as a password.

# cliphist has no option for where to store the history, but follows XDG_CACHE_HOME
history() {
    XDG_CACHE_HOME=$XDG_RUNTIME_DIR cliphist "$@"
}

case "$1" in
    watch)
        # The lock keeps this to one copy when sway is reloaded
        exec 9> "$XDG_RUNTIME_DIR/cliphist.lock"
        flock -n 9 || exit 0
        export XDG_CACHE_HOME="$XDG_RUNTIME_DIR"
        # Without a type, only text is picked up
        wl-paste --type text --watch cliphist store &
        exec wl-paste --type image --watch cliphist store ;;
    pick)
        item=$(history list | fuzzel --dmenu --with-nth=2 --placeholder="Clipboard..." --width=60)
        [ -n "$item" ] || exit 0  # cancelled
        printf '%s\n' "$item" | history decode | wl-copy
        exec "$(dirname "$0")/paste.sh" ;;
    wipe)
        history wipe ;;
esac
