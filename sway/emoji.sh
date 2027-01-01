#!/bin/sh
# Pick an emoji and paste it into the focused window. It stays on the clipboard too.
# Pasting works in more apps than typing it with wtype, which has trouble with Electron.
emoji=$(rofimoji --selector fuzzel --action print --skin-tone neutral --prompt "" \
    --selector-args="--placeholder=Emoji... --width=44")
[ -n "$emoji" ] || exit 0  # cancelled

printf %s "$emoji" | wl-copy
exec "$(dirname "$0")/paste.sh"
