#!/bin/bash

echo "🚀 Garmin Connect IQ Development Server"
echo "======================================="

# SDK パス取得
SDK_PATH=$(find ~/Library/Application\ Support/Garmin/ConnectIQ/Sdks -name "connectiq-sdk-mac-*" | head -1)
if [ -z "$SDK_PATH" ]; then
    echo "❌ Connect IQ SDK not found"
    exit 1
fi

echo "📍 SDK: $(basename "$SDK_PATH")"

# シミュレーター起動
if ! pgrep -f "ConnectIQ.app" > /dev/null; then
    echo "📱 Starting Connect IQ Simulator..."
    open "$SDK_PATH/bin/ConnectIQ.app"
    sleep 3
fi

# 初回ビルド
echo "🔨 Initial build..."
./build.sh

echo ""
echo "✅ Development server ready!"
echo "   • Edit source files"
echo "   • Run: ./build.sh"
echo "   • Debug: ./debug.sh"
echo "   • Watch: ./watch.sh"
echo ""