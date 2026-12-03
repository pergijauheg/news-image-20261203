#!/bin/sh
# Render frontpage.html to entry.png with headless Chromium (local build step only).
# main.py (the submitted program) does NOT use a browser: it only copies entry.png.
set -e
DIR=$(cd "$(dirname "$0")" && pwd)
# Plain Playwright headless shell (no licence check) renders the page.
CHROME="$HOME/.cache/ms-playwright/chromium_headless_shell-1255/chrome-headless-shell-linux64/chrome-headless-shell"
"$CHROME" --no-sandbox --disable-gpu --hide-scrollbars \
  --window-size=1024,1024 --screenshot="$DIR/entry.png" \
  "file://$DIR/frontpage.html" 2>/dev/null
python3 -c "import os; p='$DIR/entry.png'; print(p, os.path.getsize(p), 'bytes')"
python3 -c "from PIL import Image; im=Image.open('$DIR/entry.png'); print(im.size, im.mode)"
