#!/usr/bin/env bash
# Põe cada captura dentro de um monitor desenhado e grava em docs/vitrine.
set -euo pipefail
raiz="$(cd "$(dirname "$0")/../.." && pwd)"
entrada="${1:-$HOME/Pictures/barro-vitrine}"; saida="$raiz/docs/vitrine"; mkdir -p "$saida"
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
for f in "$entrada"/*.png; do
  n=$(basename "$f" .png)
  magick "$f" -resize 1920x1080^ -gravity center -extent 1920x1080 "$tmp/ecra.png"
  magick -size 2400x1600 radial-gradient:'#3a2418-#0c0807' \
    \( -size 2400x1600 xc:none -fill '#000000b0' -draw 'roundrectangle 232,162 2168,1290 34,34' -draw 'ellipse 1200,1478 440,26 0,360' -blur 0x34 \) -composite \
    -fill '#2b2523' -draw 'polygon 1105,1250 1295,1250 1330,1440 1070,1440' \
    -fill '#3a3230' -draw 'roundrectangle 900,1432 1500,1466 16,16' \
    -fill '#141110' -stroke '#4a403b' -strokewidth 2 -draw 'roundrectangle 220,120 2180,1262 30,30' \
    -stroke none "$tmp/ecra.png" -gravity northwest -geometry +240+140 -composite \
    -fill '#8a7d72' -draw 'circle 1200,1246 1204,1246' \
    -resize 2000x -strip -quality 90 "$saida/$n.jpg"
  echo "montado: $n"
done
