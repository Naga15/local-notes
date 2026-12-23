#!/bin/bash
# Opens Local Notes. The page is copied to one fixed place and opened from there every time,
# so the browser keeps its notes storage between launches. Nothing is uploaded.
set -euo pipefail

RES="$(cd "$(dirname "$0")" && pwd)"
DEST="$HOME/Library/Application Support/Local Notes"
mkdir -p "$DEST"
page="$DEST/Local-Notes.html"
cmp -s "$RES/Local-Notes.html" "$page" 2>/dev/null || cp "$RES/Local-Notes.html" "$page"

[ -n "${LOCAL_NOTES_DRY_RUN:-}" ] && { echo "$page"; exit 0; }

url="file://$(printf '%s' "$page" | sed 's/ /%20/g')"
for app in "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
           "$HOME/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
           "/Applications/Microsoft Edge.app/Contents/MacOS/Microsoft Edge" \
           "/Applications/Brave Browser.app/Contents/MacOS/Brave Browser" \
           "/Applications/Chromium.app/Contents/MacOS/Chromium"; do
  if [ -x "$app" ]; then
    nohup "$app" --app="$url" >/dev/null 2>&1 &
    exit 0
  fi
done
open "$page"   # default browser (Safari): works, but notes stay in the browser (no folder option)
