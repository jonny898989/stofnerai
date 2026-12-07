#!/bin/bash
cd "$(dirname "$0")"
B=/usr/bin/chromium
rm -rf /tmp/chrshot
timeout 90 "$B" --headless=new --no-sandbox --disable-gpu --hide-scrollbars \
  --user-data-dir=/tmp/chrshot --window-size=1280,2600 --virtual-time-budget=4000 \
  --screenshot=shot_desktop.png "file://$PWD/index.html" >/tmp/shot1.log 2>&1
echo "exit1=$?"
timeout 90 "$B" --headless=new --no-sandbox --disable-gpu --hide-scrollbars \
  --user-data-dir=/tmp/chrshot --window-size=420,1800 --virtual-time-budget=4000 \
  --screenshot=shot_mobil.png "file://$PWD/index.html" >/tmp/shot2.log 2>&1
echo "exit2=$?"
ls -la shot_*.png 2>&1
