#!/bin/bash
cd /home/rakazo/bots/cmwl0g5bkeh94ssgaxxvc3ytu/site/img/v4
UA="Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 Chrome/131.0 Safari/537.36"
curl -sSL -m 40 -A "$UA" -o shop_c.jpg "https://cdn.stocksnap.io/img-thumbs/960w/RZWM4T2UAD.jpg"
curl -sSL -m 40 -A "$UA" -o shop_d.jpg "https://images.rawpixel.com/editor_1024/czNmcy1wcml2YXRlL3Jhd3BpeGVsX2ltYWdlcy93ZWJzaXRlX2NvbnRlbnQvbHIvbnM2NDctaW1hZ2Uta3d2eWN3OXcuanBn.jpg"
identify -format "%f %wx%h\n" shop_c.jpg shop_d.jpg
