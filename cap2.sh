#!/bin/bash
export DISPLAY=:3
cd /home/rakazo/bots/cmwl0g5bkeh94ssgaxxvc3ytu/site
W=$(xdotool search --class chromium | tail -1)
xdotool windowactivate "$W"
xdotool key --window "$W" ctrl+Home
sleep 1.5
import -window root s_hero.png
for i in $(seq 1 8); do xdotool key --window "$W" Down; done; sleep 1
import -window root s_lage.png
for i in $(seq 1 8); do xdotool key --window "$W" Down; done; sleep 1
import -window root s_pakete.png
for i in $(seq 1 8); do xdotool key --window "$W" Down; done; sleep 1
import -window root s_ablauf.png
for i in $(seq 1 9); do xdotool key --window "$W" Down; done; sleep 1
import -window root s_fragen.png
ls -la s_*.png
