#!/bin/bash
export DISPLAY=:3
cd /home/rakazo/bots/cmwl0g5bkeh94ssgaxxvc3ytu/site
W=$(xdotool search --class chromium | tail -1)
xdotool windowactivate "$W"
xdotool key --window "$W" ctrl+r
sleep 4
xdotool key --window "$W" ctrl+Home
sleep 2
import -window root v3_hero.png
echo ok
