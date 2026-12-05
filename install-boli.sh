#!/bin/bash
# Boli installer for Apple Silicon Macs (M1 or later).
# Put this script, the Boli .app.zip, the .gguf model and glossary.txt in one
# folder (for example Downloads), then run:   bash install-boli.sh
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
DATA="$HOME/Library/Application Support/app.boli.lectures"
# The newest download first, so files from an earlier release in the same folder are not picked.
APP_ZIP="$(ls -t "$HERE"/Boli*.app.zip 2>/dev/null | head -1 || true)"
MODEL="$(ls -t "$HERE"/*.gguf 2>/dev/null | head -1 || true)"

[ "$(uname -m)" = "arm64" ] || { echo "Boli needs an Apple Silicon Mac (M1 or later)."; exit 1; }
[ -n "$APP_ZIP" ] || { echo "Boli .app.zip not found next to this script."; exit 1; }
[ -n "$MODEL" ] || { echo "The .gguf model file was not found next to this script."; exit 1; }
if pgrep -f "/Applications/Boli.app/Contents/MacOS/" >/dev/null 2>&1; then
  echo "Boli is running. Quit it from its menu-bar icon, then run this again."; exit 1
fi

echo "1/3 Installing Boli in /Applications"
TMP="$(mktemp -d)"
ditto -x -k "$APP_ZIP" "$TMP"
if [ -d /Applications/Boli.app ]; then
  mv /Applications/Boli.app "$HOME/.Trash/Boli-previous-$(date +%Y%m%d-%H%M%S).app"
  echo "    (the previous Boli was moved to the Trash)"
fi
ditto "$TMP/Boli.app" /Applications/Boli.app
rm -rf "$TMP"
# Boli is not notarized by Apple: clear the download flag once so macOS opens it.
xattr -dr com.apple.quarantine /Applications/Boli.app 2>/dev/null || true

echo "2/3 Placing the speech model and the course glossary"
mkdir -p "$DATA/models"
cp "$MODEL" "$DATA/models/"
if [ -f "$HERE/glossary.txt" ]; then
  [ -f "$DATA/glossary.txt" ] && cp "$DATA/glossary.txt" "$DATA/glossary.previous.txt"
  cp "$HERE/glossary.txt" "$DATA/glossary.txt"
fi

echo "3/3 Opening Boli"
open /Applications/Boli.app
cat <<MSG

Done. In Boli:
  - Allow the Microphone, and Accessibility (System Settings > Privacy & Security),
    when it asks. Accessibility lets Boli type the text where your cursor is.
  - Settings > Models: choose "$(basename "$MODEL" .gguf)".
  - Hold Option+Space to dictate (you can change the key in Settings).
Everything runs on this Mac; no audio or text is sent anywhere.
To switch the course glossary off, delete:
  $DATA/glossary.txt
MSG
