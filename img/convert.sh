#!/usr/bin/env sh

for img in *.{jpg,JPG,jpeg,JPEG,png,PNG}; do
  [ -e "$img" ] || continue
  nome="${img%.*}"
  magick "$img" -strip -resize "1200x1200>" -quality 80 "${nome}.webp"
  echo "Convertida: ${nome}.webp"
done
