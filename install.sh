#!/bin/bash
# Builds "Done Banner.app" into ~/Applications and prints the hook to add to your settings.
# Safe to run again. It does not edit your Claude Code settings.
set -eu
cd "$(dirname "$0")"
APP="${DONE_BANNER_DIR:-$HOME/Applications}/Done Banner.app"
ICON="/Applications/Claude.app/Contents/Resources/electron.icns"

command -v swiftc >/dev/null || { echo "swiftc not found. Run: xcode-select --install" >&2; exit 1; }

mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
swiftc -O main.swift -o "$APP/Contents/MacOS/done-banner"
install -m 755 hook.sh "$APP/Contents/Resources/hook.sh"
# The icon comes from your own copy of Claude and is not part of this project.
if [ -e "$ICON" ]; then cp "$ICON" "$APP/Contents/Resources/icon.icns"; fi
cat > "$APP/Contents/Info.plist" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>CFBundleIdentifier</key><string>local.done-banner</string>
  <key>CFBundleName</key><string>Done Banner</string>
  <key>CFBundleExecutable</key><string>done-banner</string>
  <key>CFBundleIconFile</key><string>icon</string>
  <key>CFBundlePackageType</key><string>APPL</string>
  <key>CFBundleShortVersionString</key><string>0.1.0</string>
  <key>LSUIElement</key><true/>
</dict></plist>
PLIST
codesign --force --sign - "$APP" 2>/dev/null

cat <<EOF
Built: $APP

Add this to "hooks" in ~/.claude/settings.json
(if you already have a "Stop" list, add only the inner { "hooks": [...] } entry to it):

  "Stop": [
    {
      "hooks": [
        {
          "type": "command",
          "command": "\"$APP/Contents/Resources/hook.sh\"",
          "async": true
        }
      ]
    }
  ]

Then show a test banner, and choose Allow when macOS asks:

  open -g -n "$APP" --args "Test"
EOF
