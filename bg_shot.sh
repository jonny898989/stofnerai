#!/bin/bash
cd /home/rakazo/bots/cmwl0g5bkeh94ssgaxxvc3ytu/site
rm -rf /tmp/cbg; mkdir -p /tmp/cbg
nohup /usr/bin/chromium --headless=new --no-sandbox --disable-gpu --disable-dev-shm-usage --hide-scrollbars --user-data-dir=/tmp/cbg --window-size=1366,1150 --screenshot=v2_top.png "file://$PWD/vorschau2.html" </dev/null >/tmp/cbg.log 2>&1 &
echo gestartet
