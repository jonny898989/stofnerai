#!/bin/bash
echo "DISPLAY=$DISPLAY"
for b in import scrot xwd chromium chromium-browser xdotool; do printf "%s: %s\n" "$b" "$(command -v $b)"; done
