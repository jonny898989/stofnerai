#!/bin/bash
cd /home/rakazo/bots/cmwl0g5bkeh94ssgaxxvc3ytu/site/img/v4 2>/dev/null || { mkdir -p /home/rakazo/bots/cmwl0g5bkeh94ssgaxxvc3ytu/site/img/v4; cd /home/rakazo/bots/cmwl0g5bkeh94ssgaxxvc3ytu/site/img/v4; }
UA="Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 Chrome/131.0 Safari/537.36"
dl() { curl -sSL -m 45 -A "$UA" -o "$1" "$2" && echo "$1 $(stat -c%s "$1")"; }
dl shop_a.jpg "https://cdn.stocksnap.io/img-thumbs/960w/DIHXDJ07WY.jpg"
dl shop_b.jpg "https://upload.wikimedia.org/wikipedia/commons/7/7a/Save-On-Foods_online_order_pickup_fridges.jpg"
dl gastro_a.jpg "https://images.rawpixel.com/editor_1024/cHJpdmF0ZS9zdGF0aWMvaW1hZ2Uvd2Vic2l0ZS8yMDIyLTA0L2xyL3B4ODM4MjQ5LWltYWdlLWt3dnV6aTE5LmpwZw.jpg"
dl gastro_b.jpg "https://cdn.stocksnap.io/img-thumbs/960w/0HCMIT272C.jpg"
dl hand_a.jpg "https://images.rawpixel.com/editor_1024/czNmcy1wcml2YXRlL3Jhd3BpeGVsX2ltYWdlcy93ZWJzaXRlX2NvbnRlbnQvbHIvaXMxMjkwNy1pbWFnZS1rd3lzZXN4NS5qcGc.jpg"
dl hand_b.jpg "https://cdn.stocksnap.io/img-thumbs/960w/RKR8CFTODQ.jpg"
dl hero_a.jpg "https://pd.w.org/2024/02/73365c4fbaa233d70.58733648-2048x1536.jpeg"
dl band_a.jpg "https://cdn.stocksnap.io/img-thumbs/960w/VMBHOPBDVR.jpg"
for f in *.jpg; do identify -format "%f %wx%h\n" "$f" 2>/dev/null; done
