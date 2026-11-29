#!/bin/sh
# Renders poster.html to entry.png at exactly 1024x1024 using the headless
# Chromium bundled with the sandbox's Playwright cache. Deterministic: the
# same HTML, fonts and flags always produce the same PNG bytes (verified by
# rendering twice and comparing sha256). Exits non-zero if the render fails
# or the output is not 1024x1024 / over 1 MiB.
set -eu
cd "$(dirname "$0")"

CHROME="$HOME/.cache/ms-playwright/chromium_headless_shell-1255/chrome-headless-shell-linux64/chrome-headless-shell"
if [ ! -x "$CHROME" ]; then
  CHROME="$HOME/.cache/ms-playwright/chromium-1255/chrome-linux64/chrome"
fi

"$CHROME" --headless --disable-gpu --no-sandbox --hide-scrollbars \
  --force-device-scale-factor=1 --window-size=1024,1024 \
  --screenshot="$PWD/entry.png" --virtual-time-budget=5000 \
  "file://$PWD/poster.html"

python3 - "$PWD/entry.png" <<'PY'
import struct, sys
path = sys.argv[1]
with open(path, 'rb') as f:
    data = f.read()
assert data[:8] == b'\x89PNG\r\n\x1a\n', 'not a PNG'
w, h = struct.unpack('>II', data[16:24])
assert (w, h) == (1024, 1024), f'expected 1024x1024, got {w}x{h}'
assert len(data) <= 1048576, f'over 1 MiB: {len(data)} bytes'
print(f'entry.png OK: {w}x{h}, {len(data)} bytes')
PY
