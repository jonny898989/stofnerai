#!/bin/bash
set -e
cd /home/rakazo/bots/cmwl0g5bkeh94ssgaxxvc3ytu/site/img
convert v4/shop_c.jpg -gravity center -crop 4:3 +repage -resize 720x540 -quality 84 v3/f-shop.webp
identify -format "%f %wx%h %b\n" v3/f-shop.webp
cd /home/rakazo/bots/cmwl0g5bkeh94ssgaxxvc3ytu
sed -i 's|alt="Abholregal mit online bestellter Ware im Markt"|alt="Bestellung am Laptop mit Kreditkarte"|' site/index.html
grep -n 'f-shop.webp' site/index.html
