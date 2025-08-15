#!/bin/bash

# 開発サーバー起動・初回ビルド・実行
echo "🚀 Starting development server..."
./dev.sh
echo "🔨 Initial build & run..."
./build.sh --run

echo ""
echo "👀 Watching for file changes..."
echo "   Press Ctrl+C to stop"
echo ""

# macOS の fswatch を使用（要インストール: brew install fswatch）
if command -v fswatch > /dev/null; then
    fswatch -o source/ resources/ manifest.xml monkey.jungle | while read num; do
        echo "📝 Files changed, rebuilding..."
        ./build.sh --run
        echo ""
    done
else
    # fswatch がない場合の代替手段
    echo "⚠️  fswatch not found. Install with: brew install fswatch"
    echo "   Using fallback polling method..."
    
    while true; do
        ./build.sh --run
        sleep 2
    done
fi