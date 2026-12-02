#!/usr/bin/env bash
# Render art/kitten.svg to entry.png (1024x1024) with headless Chrome, then crop.
set -e
cd "$(dirname "$0")"
CHROME="/c/Program Files/Google/Chrome/Application/chrome.exe"
PROFILE="$(mktemp -d)"
WIN_SVG="$(cygpath -w "$PWD/kitten.svg")"
WIN_OUT="$(cygpath -w "$PWD/raw.png")"
"$CHROME" --headless=new --disable-gpu --hide-scrollbars --user-data-dir="$(cygpath -w "$PROFILE")" \
  --window-size=1024,1200 --screenshot="$WIN_OUT" "file:///${WIN_SVG//\\//}"
python -c "from PIL import Image; im=Image.open('raw.png').convert('RGB').crop((0,0,1024,1024)); im.save('../entry.png', format='JPEG', quality=92)"
rm -f raw.png
ls -la ../entry.png
