#!/bin/zsh
# Builds StickyFix.app and installs it to ~/Applications.
set -e
cd "$(dirname "$0")"
APP=StickyFix.app
rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS"
[[ -f icon.png ]] || swift render_icon.swift
mkdir -p "$APP/Contents/Resources"
cp icon.png "$APP/Contents/Resources/"
swiftc -O main.swift -o "$APP/Contents/MacOS/StickyFix"
cat > "$APP/Contents/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>CFBundleName</key><string>StickyFix</string>
  <key>CFBundleIdentifier</key><string>com.brianellissound.stickyfix</string>
  <key>CFBundleExecutable</key><string>StickyFix</string>
  <key>CFBundlePackageType</key><string>APPL</string>
  <key>CFBundleShortVersionString</key><string>1.0</string>
  <key>LSMinimumSystemVersion</key><string>13.0</string>
  <key>LSUIElement</key><true/>
</dict></plist>
PLIST
codesign --force --sign - "$APP"
pkill -x StickyFix || true
rm -rf ~/Applications/$APP
cp -R "$APP" ~/Applications/
open ~/Applications/$APP
