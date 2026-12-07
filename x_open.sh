#!/bin/bash
export DISPLAY=:3
cd /home/rakazo/bots/cmwl0g5bkeh94ssgaxxvc3ytu/site
W=$(xdotool search --class chromium | tail -1)
echo "win=$W"
xdotool windowactivate "$W"
sleep 1
xdotool key --window "$W" ctrl+t
sleep 1
xdotool type --window "$W" --delay 12 "file:///home/rakazo/bots/cmwl0g5bkeh94ssgaxxvc3ytu/site/vorschau2.html"
sleep 1
xdotool key --window "$W" Return
sleep 5
import -window root /home/rakazo/bots/cmwl0g5bkeh94ssgaxxvc3ytu/site/v2_top.png
ls -la /home/rakazo/bots/cmwl0g5bkeh94ssgaxxvc3ytu/site/v2_top.png
