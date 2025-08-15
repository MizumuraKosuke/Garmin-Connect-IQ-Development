#!/bin/bash

SDK_PATH=$(find ~/Library/Application\ Support/Garmin/ConnectIQ/Sdks -name "connectiq-sdk-mac-*" | head -1)
DEVICE="fenix7"
OUTPUT_FILE="bin/debug_${DEVICE}.prg"

mkdir -p bin

echo "🔍 Debug build..."

java -Xms1g -Dfile.encoding=UTF-8 -Dapple.awt.UIElement=true \
  -jar "$SDK_PATH/bin/monkeybrains.jar" \
  -o "$OUTPUT_FILE" \
  -f monkey.jungle \
  -y "./developer_key" \
  -d "$DEVICE" \
  -g -w > debug.log 2>&1

if [ $? -eq 0 ]; then
    echo "✅ Debug build successful"
    echo "📄 Debug log: debug.log"
    
    "$SDK_PATH/bin/monkeydo" "$OUTPUT_FILE" "$DEVICE" 2>/dev/null &
else
    echo "❌ Debug build failed"
    echo "📄 Check debug.log for details"
    exit 1
fi