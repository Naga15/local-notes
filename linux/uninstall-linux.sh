#!/bin/bash
# Removes what install-linux.sh added. Your notes are kept.
set -euo pipefail
DATA="${XDG_DATA_HOME:-$HOME/.local/share}"
rm -f "$DATA/local-notes-app/open-notes.sh" "$DATA/local-notes-app/Local-Notes.html"
rmdir "$DATA/local-notes-app" 2>/dev/null || true
rm -f "$DATA/applications/local-notes.desktop" "$DATA/icons/hicolor/256x256/apps/local-notes.png"
command -v update-desktop-database >/dev/null 2>&1 && update-desktop-database "$DATA/applications" >/dev/null 2>&1 || true
echo "Local Notes removed. Your notes were kept."
