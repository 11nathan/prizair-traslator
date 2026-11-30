#!/usr/bin/env bash
# Modified by Prizair. Original copyright and Apache-2.0 license apply.
set -euo pipefail
cd "$(dirname "$0")/.."

[[ -d "build/Prizair Traslator.app" && -f build/dmg/background.tiff ]] || { echo "run scripts/package.sh first" >&2; exit 1; }
WORK=/tmp/cicada-dmg-template
[[ ! -e "/Volumes/Prizair Traslator" ]] || { echo "eject the volume named Prizair Traslator first" >&2; exit 1; }
rm -rf "$WORK" && mkdir -p "$WORK/stage/.background"
cp -R "build/Prizair Traslator.app" "$WORK/stage/"
ln -s /Applications "$WORK/stage/Applications"
cp build/dmg/background.tiff "$WORK/stage/.background/background.tiff"
hdiutil create -quiet -srcfolder "$WORK/stage" -volname "Prizair Traslator" -fs HFS+ -format UDRW -size 60m "$WORK/rw.dmg"
hdiutil attach -quiet -readwrite -noverify -noautoopen "$WORK/rw.dmg"

osascript <<'APPLESCRIPT'
tell application "Finder"
  tell disk "Prizair Traslator"
    open
    set current view of container window to icon view
    set toolbar visible of container window to false
    set statusbar visible of container window to false
    set the bounds of container window to {200, 120, 840, 668}
    set opts to the icon view options of container window
    set arrangement of opts to not arranged
    set icon size of opts to 112
    set text size of opts to 13
    set background picture of opts to file ".background:background.tiff"
    set position of item "Prizair Traslator.app" of container window to {170, 175}
    set position of item "Applications" of container window to {470, 175}
    update without registering applications
    delay 2
    close
  end tell
end tell
APPLESCRIPT

sync
mkdir -p Resources/dmg
cp "/Volumes/Prizair Traslator/.DS_Store" Resources/dmg/DS_Store
hdiutil detach "/Volumes/Prizair Traslator" -quiet
rm -rf "$WORK"
echo "Updated Resources/dmg/DS_Store"
