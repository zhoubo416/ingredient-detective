#!/bin/bash
# Package local captures for App Store Connect without modifying the source PNGs.
set -euo pipefail
cd "$(dirname "$0")/../.."
base=screenshots/store-p0
for width in 1320 1206; do
  for src in "$base/$width"/*; do
    lang=$(basename "$src")
    dest="$base/upload/screenshots/$lang"
    mkdir -p "$dest"
    for original in "$src"/*.png; do
      target="$dest/$width-$(basename "$original" .png).jpg"
      if [[ ! -f "$target" || "$original" -nt "$target" ]]; then
        sips -s format jpeg -s formatOptions 95 "$original" --out "$target" >/dev/null
      fi
    done
  done
done
python3 tool/app_store/validate.py
