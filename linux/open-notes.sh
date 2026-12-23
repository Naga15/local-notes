#!/bin/bash
# Opens Local Notes. The page is copied to one fixed place and opened from there every time,
# so the browser keeps its notes storage between launches. Nothing is uploaded.
set -euo pipefail

RES="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"   # follows the /usr/bin/local-notes link of the .deb

# Pick a browser. Chromium-based browsers open it as an app window and can keep notes in a folder.
browser=""
for b in google-chrome google-chrome-stable chromium chromium-browser microsoft-edge microsoft-edge-stable brave-browser vivaldi; do
  if command -v "$b" >/dev/null 2>&1; then browser="$(command -v "$b")"; break; fi
done
flatpak_id=""
if [ -z "$browser" ] && command -v flatpak >/dev/null 2>&1; then
  for id in com.google.Chrome org.chromium.Chromium com.microsoft.Edge com.brave.Browser; do
    if flatpak info "$id" >/dev/null 2>&1; then flatpak_id="$id"; break; fi
  done
fi

# Snap and Flatpak browsers cannot see hidden folders, so use a folder they can read.
DEST="${XDG_DATA_HOME:-$HOME/.local/share}/local-notes"
case "$(readlink -f "$browser" 2>/dev/null || true)" in
  /snap/*) DEST="$HOME/snap/$(basename "$(readlink -f "$browser")")/common/LocalNotes" ;;
esac
[ -n "$flatpak_id" ] && DEST="$HOME/.var/app/$flatpak_id/data/LocalNotes"
mkdir -p "$DEST"
page="$DEST/Local-Notes.html"
cmp -s "$RES/Local-Notes.html" "$page" 2>/dev/null || cp "$RES/Local-Notes.html" "$page"

[ -n "${LOCAL_NOTES_DRY_RUN:-}" ] && { echo "$page"; exit 0; }

url="file://$(printf '%s' "$page" | sed 's/ /%20/g')"
if [ -n "$browser" ]; then
  nohup "$browser" --app="$url" >/dev/null 2>&1 &
elif [ -n "$flatpak_id" ]; then
  nohup flatpak run "$flatpak_id" --app="$url" >/dev/null 2>&1 &
else
  xdg-open "$page" >/dev/null 2>&1 &   # default browser (Firefox): works, notes stay in the browser
fi
