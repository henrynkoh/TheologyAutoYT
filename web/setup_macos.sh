#!/bin/bash

echo "=== Master Project Hub - macOS Setup ==="
echo

# Get the current directory
CURRENT_DIR=$(pwd)
HUB_FILE="$CURRENT_DIR/master_hub.html"
DESKTOP_PATH="$HOME/Desktop"

echo "📁 Current directory: $CURRENT_DIR"
echo "📄 Hub file: $HUB_FILE"
echo

# Create desktop shortcut
echo "1. Creating desktop shortcut..."
if [ -f "$HUB_FILE" ]; then
    # Create a symbolic link on desktop
    ln -sf "$HUB_FILE" "$DESKTOP_PATH/Master Project Hub.html"
    echo "✅ Desktop shortcut created: $DESKTOP_PATH/Master Project Hub.html"
else
    echo "❌ Hub file not found: $HUB_FILE"
fi

echo

echo "🎉 macOS Setup Complete!"
echo
echo "📋 What was set up:"
echo "   ✅ Desktop shortcut created"
echo
echo "🚀 Next steps:"
echo "   1. Double-click 'Master Project Hub.html' on your desktop"
echo "   2. Set your browser to open this page on startup"
echo "   3. For iPhone setup, see setup_instructions.md"
