#!/bin/sh
# Lock the screen with hyprlock, and return once it is locked. Waiting matters before
# sleeping, and hyprlock has no option for it, so watch its log.
# If hyprlock fails or crashes, swaylock takes over.
cd "$(dirname "$(readlink -f "$0")")" || exit 1
pgrep -x 'hyprlock|swaylock' > /dev/null && exit 0

log=$XDG_RUNTIME_DIR/hyprlock.log
: > "$log"
{ hyprlock -v -c "$PWD/hyprlock.conf" || swaylock -f -i debian.png; } > "$log" 2>&1 &

# Up to 4 seconds: systemd only delays sleep for 5
for _ in $(seq 40); do
    grep -q onLockLocked "$log" && exit 0
    pgrep -x swaylock > /dev/null && exit 0
    sleep 0.1
done
exit 1
