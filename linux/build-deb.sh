#!/bin/bash
# Builds dist/local-notes_<version>_all.deb for Debian, Ubuntu, Mint and other dpkg-based systems.
# Run on Linux after `python3 build.py`:   bash linux/build-deb.sh [version]
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"; ROOT="$HERE/.."
VER="${1:-1.0.0}"
STAGE="$(mktemp -d)/local-notes_${VER}_all"
SHARE="$STAGE/usr/share"
mkdir -p "$STAGE/DEBIAN" "$STAGE/usr/bin" "$SHARE/local-notes" "$SHARE/applications" "$SHARE/icons/hicolor/256x256/apps" "$SHARE/doc/local-notes"

install -m 644 "$ROOT/dist/Local-Notes.html" "$SHARE/local-notes/"
install -m 755 "$HERE/open-notes.sh" "$SHARE/local-notes/open-notes.sh"
ln -s ../share/local-notes/open-notes.sh "$STAGE/usr/bin/local-notes"
install -m 644 "$ROOT/mac/icon.png" "$SHARE/icons/hicolor/256x256/apps/local-notes.png"
install -m 644 "$ROOT/LICENSE" "$SHARE/doc/local-notes/copyright"
cat > "$SHARE/applications/local-notes.desktop" <<DESK
[Desktop Entry]
Type=Application
Name=Local Notes
GenericName=Notes
Comment=Notes and to-dos that stay on this computer
Exec=/usr/bin/local-notes
Icon=local-notes
Terminal=false
Categories=Office;Utility;
Keywords=notes;todo;tasks;markdown;
StartupNotify=false
DESK
cat > "$STAGE/DEBIAN/control" <<CTRL
Package: local-notes
Version: $VER
Section: text
Priority: optional
Architecture: all
Maintainer: Naga15 <15844219+Naga15@users.noreply.github.com>
Homepage: https://github.com/Naga15/local-notes
Recommends: chromium | chromium-browser | google-chrome-stable | microsoft-edge-stable | firefox
Description: Notes and to-dos that never leave your computer
 Searchable Markdown notes with tags, links between notes, pictures and
 to-dos with due dates and repeats. Notes can be kept as plain .md files in
 a folder you choose. Runs entirely on this computer inside a browser window,
 and the page itself blocks every internet connection.
CTRL
mkdir -p "$ROOT/dist"
dpkg-deb --build --root-owner-group "$STAGE" "$ROOT/dist/local-notes_${VER}_all.deb" >/dev/null
echo "$ROOT/dist/local-notes_${VER}_all.deb"
