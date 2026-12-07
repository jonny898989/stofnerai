#!/bin/bash
export DISPLAY=:3
cd /home/rakazo/bots/cmwl0g5bkeh94ssgaxxvc3ytu/site
W=$(xdotool search --class chromium | tail -1)
xdotool windowactivate "$W"
xdotool windowsize "$W" 402 850
sleep 2
xdotool key --window "$W" ctrl+Home
sleep 2
import -window "$W" m_hero.png
for i in $(seq 1 7); do xdotool key --window "$W" Down; done; sleep 1
import -window "$W" m_lage.png
for i in $(seq 1 8); do xdotool key --window "$W" Down; done; sleep 1
import -window "$W" m_pakete.png
xdotool windowsize "$W" 1280 800
sleep 1
ls -la m_*.png
