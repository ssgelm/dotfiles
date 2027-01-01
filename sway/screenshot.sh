#!/bin/sh
# Save a screenshot to ~/Pictures/Screenshots and copy it. Usage: screenshot.sh [area]
dir=~/Pictures/Screenshots
file=$dir/$(date +%Y-%m-%d_%H-%M-%S).png
mkdir -p "$dir"

if [ "$1" = area ]; then
    area=$(slurp) || exit 0  # cancelled with Escape
    grim -g "$area" "$file" || exit 1
else
    grim "$file" || exit 1
fi

wl-copy --type image/png < "$file"
dunstify -a Screenshot -i "$file" "Screenshot copied" "$(basename "$file")"
