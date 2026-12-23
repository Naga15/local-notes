#!/bin/bash
# Installs Local Notes for this user: an entry in the applications menu. Nothing needs root.
# Run from the unpacked folder:   bash linux/install-linux.sh
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
DATA="${XDG_DATA_HOME:-$HOME/.local/share}"
DEST="$DATA/local-notes-app"
APPS="$DATA/applications"

mkdir -p "$DEST" "$APPS" "$DATA/icons/hicolor/256x256/apps"
cp "$HERE/../Local-Notes.html" "$HERE/open-notes.sh" "$DEST/"
chmod +x "$DEST/open-notes.sh"
cp "$HERE/../icon.png" "$DATA/icons/hicolor/256x256/apps/local-notes.png"

cat > "$APPS/local-notes.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=Local Notes
GenericName=Notes
Comment=Notes and to-dos that stay on this computer
Exec="$DEST/open-notes.sh"
Icon=local-notes
Terminal=false
Categories=Office;Utility;
Keywords=notes;todo;tasks;markdown;
StartupNotify=false
EOF

command -v update-desktop-database >/dev/null 2>&1 && update-desktop-database "$APPS" >/dev/null 2>&1 || true
command -v gtk-update-icon-cache >/dev/null 2>&1 && gtk-update-icon-cache -q -t "$DATA/icons/hicolor" >/dev/null 2>&1 || true

echo
echo "Installed Local Notes for $(whoami). Open it from your applications menu."
echo "Google Chrome, Chromium, Edge or Brave is recommended: they can keep your notes as files in a folder."
echo "To remove it:  bash linux/uninstall-linux.sh   (your notes are kept)"
