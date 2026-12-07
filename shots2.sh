#!/bin/bash
cd "$(dirname "$0")"
rm -rf /tmp/chrshot2
timeout 60 /usr/bin/chromium --headless=old --no-sandbox --disable-gpu --disable-dev-shm-usage \
  --no-zygote --single-process --hide-scrollbars --user-data-dir=/tmp/chrshot2 \
  --window-size=1280,2600 --screenshot=shot_desktop.png "file://$PWD/index.html" 2>&1 | tail -5
echo "exit=$?"
ls -la shot_desktop.png 2>&1
