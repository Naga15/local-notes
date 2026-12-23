#!/bin/bash
# Builds "Local Notes.app" on this Mac and installs it to ~/Applications (Spotlight and Launchpad find it).
# Run in Terminal from the downloaded folder, after `python3 build.py`:   bash mac/install-mac.sh
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$HERE/.."
# LOCAL_NOTES_APP_DIR builds the app somewhere else (used to make the download on GitHub).
APPDIR="${LOCAL_NOTES_APP_DIR:-$HOME/Applications}"
APP="$APPDIR/Local Notes.app"
mkdir -p "$APPDIR"
rm -rf "$APP"

osacompile -o "$APP" "$HERE/main.applescript"
RES="$APP/Contents/Resources"
cp "$ROOT/dist/Local-Notes.html" "$HERE/open-notes.sh" "$RES/"
chmod +x "$RES/open-notes.sh"

ICONSET="$(mktemp -d)/applet.iconset"
mkdir -p "$ICONSET"
for s in 16 32 128 256; do
  sips -z $s $s "$HERE/icon.png" --out "$ICONSET/icon_${s}x${s}.png" >/dev/null
  sips -z $((s * 2)) $((s * 2)) "$HERE/icon.png" --out "$ICONSET/icon_${s}x${s}@2x.png" >/dev/null
done
iconutil -c icns "$ICONSET" -o "$RES/applet.icns"

PL="$APP/Contents/Info.plist"
PB=/usr/libexec/PlistBuddy
$PB -c "Delete :CFBundleIdentifier" "$PL" 2>/dev/null || true
$PB -c "Add :CFBundleIdentifier string local.notes.app" "$PL"
$PB -c "Set :CFBundleName Local Notes" "$PL" 2>/dev/null || $PB -c "Add :CFBundleName string Local Notes" "$PL"

# Editing Info.plist breaks the applet's signature; re-sign it locally (required on Apple Silicon).
codesign --force --deep --sign - "$APP" 2>/dev/null
xattr -cr "$APP" 2>/dev/null || true
[ -n "${LOCAL_NOTES_APP_DIR:-}" ] && { echo "Built: $APP"; exit 0; }
/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister -f "$APP"
touch "$APP"

echo
echo "Installed: $APP"
echo "Open it from Spotlight (Cmd+Space, type Local Notes) or Launchpad."
echo "Google Chrome or Microsoft Edge is recommended: they can keep your notes as files in a folder."
