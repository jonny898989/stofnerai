#!/bin/bash
export DISPLAY=:3
W=$(xdotool search --class chromium | tail -1)
xdotool windowactivate "$W"
for i in $(seq 1 6); do xdotool key --window "$W" Down; done
sleep 1.5
import -window root v3_hero2.png
echo ok
