#!/bin/bash

echo "=== Master Project Hub - Google Drive Upload Helper ==="
echo

# Get current directory
CURRENT_DIR=$(pwd)
echo "📁 Current directory: $CURRENT_DIR"
echo

# Check if files exist
echo "📄 Checking files to upload..."
if [ -f "master_hub_cloud.html" ]; then
    echo "✅ master_hub_cloud.html - Ready for upload"
else
    echo "❌ master_hub_cloud.html - Not found"
fi

if [ -f "master_hub.html" ]; then
    echo "✅ master_hub.html - Ready for upload"
else
    echo "❌ master_hub.html - Not found"
fi

echo

# Show file sizes
echo "📊 File sizes:"
ls -lh master_hub*.html 2>/dev/null | awk '{print "   " $5 " - " $9}'

echo

# Instructions
echo "🚀 Upload Instructions:"
echo
echo "1. 🌐 Go to Google Drive:"
echo "   https://drive.google.com"
echo
echo "2. 📁 Create a new folder:"
echo "   - Click 'New' → 'Folder'"
echo "   - Name it: 'Master Project Hub'"
echo
echo "3. 📤 Upload files:"
echo "   - Open the 'Master Project Hub' folder"
echo "   - Click 'New' → 'File upload'"
echo "   - Select: master_hub_cloud.html"
echo
echo "4. 🔗 Set sharing permissions:"
echo "   - Right-click 'master_hub_cloud.html'"
echo "   - Select 'Share'"
echo "   - Click 'Change to anyone with the link'"
echo "   - Set permission to 'Viewer'"
echo "   - Copy the shareable link"
echo
echo "5. 📱 Test access:"
echo "   - Open the link in any browser"
echo "   - Test on MacBook Pro and iPhone"
echo

# Open Google Drive
echo "🌐 Opening Google Drive in your browser..."
open "https://drive.google.com"

echo
echo "🎉 After upload, you'll have cloud access from anywhere!"
