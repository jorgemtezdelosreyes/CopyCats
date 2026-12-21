#!/bin/bash
pkill -x CopyCats 2>/dev/null
rm -rf /Applications/CopyCats.app "$HOME/Applications/CopyCats.app" "$HOME/Library/LaunchAgents/app.copycats.menubar.plist"
echo "CopyCats removed."
