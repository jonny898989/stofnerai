#!/bin/bash
cd "$(dirname "$0")"
md5sum *.html
echo "--- diff index vs quelle ---"
diff <(sed 's/[[:space:]]*$//' quelle.html) <(sed 's/[[:space:]]*$//' index.html) | head -80
echo "--- home ---"
ls -la ..
