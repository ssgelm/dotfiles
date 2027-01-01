#!/bin/sh
# Toggle the microphone and show its state. swayosd-client --input-volume mute-toggle
# reports success without muting, so use wpctl and only use swayosd for the display.
wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle || exit 1

case $(wpctl get-volume @DEFAULT_AUDIO_SOURCE@) in
    *MUTED*) swayosd-client --custom-icon microphone-sensitivity-muted-symbolic --custom-message "Microphone off" ;;
    *)       swayosd-client --custom-icon microphone-sensitivity-high-symbolic --custom-message "Microphone on" ;;
esac
