#!/bin/bash
cd /home/rakazo/bots/cmwl0g5bkeh94ssgaxxvc3ytu/site
timeout 70 /usr/bin/chromium --headless=old --no-sandbox --disable-gpu --disable-dev-shm-usage --no-zygote --single-process --hide-scrollbars --user-data-dir=/tmp/cshot9 --window-size=1366,1200 --screenshot=v2_top.png "file://$PWD/vorschau2.html" 2>&1 | tail -3
ls -la v2_top.png
