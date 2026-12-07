#!/bin/bash
cd /home/rakazo/bots/cmwl0g5bkeh94ssgaxxvc3ytu/site
B=/usr/bin/chromium
rm -rf /tmp/sh2
timeout 90 "$B" --headless=new --no-sandbox --disable-gpu --hide-scrollbars \
  --user-data-dir=/tmp/sh2 --window-size=1366,1100 --virtual-time-budget=3000 \
  --screenshot=v2_top.png "file://$PWD/vorschau2.html" >/tmp/s1.log 2>&1; echo "t=$?"
timeout 90 "$B" --headless=new --no-sandbox --disable-gpu --hide-scrollbars \
  --user-data-dir=/tmp/sh2 --window-size=1366,2400 --virtual-time-budget=3000 \
  --screenshot=v2_lang.png "file://$PWD/vorschau2.html" >/tmp/s2.log 2>&1; echo "l=$?"
timeout 90 "$B" --headless=new --no-sandbox --disable-gpu --hide-scrollbars \
  --user-data-dir=/tmp/sh2 --window-size=400,1500 --virtual-time-budget=3000 \
  --screenshot=v2_mobil.png "file://$PWD/vorschau2.html" >/tmp/s3.log 2>&1; echo "m=$?"
ls -la v2_*.png
