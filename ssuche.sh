#!/bin/bash
UA="Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 Chrome/131.0 Safari/537.36"
for q in shopping-cart online-shopping parcel; do
  echo "### $q"
  curl -sSL -m 20 -A "$UA" "https://stocksnap.io/search/$q" | grep -oE 'img-thumbs/960w/[A-Z0-9]+\.jpg' | sort -u | head -4
done
