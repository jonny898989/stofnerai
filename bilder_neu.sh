#!/bin/bash
set -e
cd /home/rakazo/bots/cmwl0g5bkeh94ssgaxxvc3ytu/site/img
V4=v4
convert $V4/hero_a.jpg -resize 2048x -gravity center -crop 2048x1280+0+0 +repage -resize 1600x1000^ -gravity center -extent 1600x1000 -quality 82 v3/hero.webp
convert $V4/band_a.jpg -gravity center -crop 960x392+0+0 +repage -resize 1600x654 -quality 82 v3/band.webp
convert $V4/shop_b.jpg -resize 1600x -gravity center -crop 4:3 +repage -resize 720x540 -quality 82 v3/f-shop.webp
convert $V4/gastro_a.jpg -gravity center -crop 4:3 +repage -resize 720x540 -quality 82 v3/f-gastro.webp
convert $V4/hand_a.jpg -gravity center -crop 4:3 +repage -resize 720x540 -quality 82 v3/f-handwerk.webp
for f in hero band f-shop f-gastro f-handwerk; do identify -format "%f %wx%h %b\n" v3/$f.webp; done
