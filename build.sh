#!/bin/bash

SDK_PATH=$(find ~/Library/Application\ Support/Garmin/ConnectIQ/Sdks -name "connectiq-sdk-mac-*" | head -1)
DEVICE="fenix7"
OUTPUT_FILE="bin/hello_world_${DEVICE}.prg"

mkdir -p bin

java -Xms1g -Dfile.encoding=UTF-8 -Dapple.awt.UIElement=true \
  -jar "$SDK_PATH/bin/monkeybrains.jar" \
  -o "$OUTPUT_FILE" \
  -f monkey.jungle \
  -y "./developer_key" \
  -d "$DEVICE" \
  -w 2>/dev/null

if [ $? -eq 0 ]; then
    echo "✅ Build successful ($(date '+%H:%M:%S'))"
    
    # 自動実行（オプション）
    if [ "$1" == "--run" ]; then
        "$SDK_PATH/bin/monkeydo" "$OUTPUT_FILE" "$DEVICE" 2>/dev/null &
    fi
else
    echo "❌ Build failed ($(date '+%H:%M:%S'))"
    exit 1
fi