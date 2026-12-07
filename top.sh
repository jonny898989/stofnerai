#!/bin/bash
export DISPLAY=:3
W=$(xdotool search --class chromium | tail -1)
xdotool windowactivate "$W"
xdotool key --window "$W" ctrl+Home
sleep 2
