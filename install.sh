#!/bin/bash
# CopyCats installer: builds from source, installs to /Applications, starts at login, opens it.
set -euo pipefail
APP="CopyCats"; ID="app.copycats.menubar"
DIR="$(cd "$(dirname "$0")" && pwd)"
say() { printf "\033[1;35m🐱 %s\033[0m\n" "$*"; }

# 1) Apple build tools (linker)
if ! xcode-select -p >/dev/null 2>&1; then
  say "Installing Apple Command Line Tools… run this script again when it finishes."
  xcode-select --install || true; exit 1
fi

# 2) Rust (only if missing)
[ -f "$HOME/.cargo/env" ] && source "$HOME/.cargo/env"
if ! command -v cargo >/dev/null 2>&1; then
  say "Installing Rust (minimal)…"
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --profile minimal
  source "$HOME/.cargo/env"
fi

# 3) Build (optimized for size)
say "Building…"
cd "$DIR" && cargo build --release --quiet

# 4) Bundle .app
B="$DIR/target/$APP.app"
rm -rf "$B"; mkdir -p "$B/Contents/MacOS" "$B/Contents/Resources"
cp target/release/copycats "$B/Contents/MacOS/$APP"
cp assets/AppIcon.icns "$B/Contents/Resources/AppIcon.icns"
cp Info.plist "$B/Contents/Info.plist"
codesign --force -s - "$B" >/dev/null 2>&1 || true

# 5) Install
pkill -x "$APP" 2>/dev/null || true
DEST="/Applications"
if ! { rm -rf "$DEST/$APP.app" && cp -R "$B" "$DEST/"; } 2>/dev/null; then
  DEST="$HOME/Applications"; mkdir -p "$DEST"; rm -rf "$DEST/$APP.app"; cp -R "$B" "$DEST/"
fi
touch "$DEST/$APP.app"   # refresh Finder/Launchpad icon

# 6) Start at login
LA="$HOME/Library/LaunchAgents/$ID.plist"; mkdir -p "$(dirname "$LA")"
cat > "$LA" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>Label</key><string>$ID</string>
<key>ProgramArguments</key><array><string>/usr/bin/open</string><string>-a</string><string>$DEST/$APP.app</string></array>
<key>RunAtLoad</key><true/>
</dict></plist>
PLIST

# 7) Launch
open "$DEST/$APP.app"
say "Done! Press ⌘⇧C (or click the cat in the menu bar) 🐾  — installed in $DEST"
