# Garmin Connect IQ Development

シンプルなGarmin WatchFace/App開発環境です。

## 初回セットアップ（一度のみ）

```bash
# 1. SDK インストール
curl -O https://developer.garmin.com/downloads/connect-iq/sdk-manager/connectiq-sdk-manager.dmg
# dmgを実行してSDK Managerをインストール、SDKとデバイスをダウンロード

# 2. VS Code拡張機能
code --install-extension garmin.monkey-c

# 3. 開発者キー生成
# VS Codeのコマンドパレット (Cmd+Shift+P) → "Monkey C: Generate a Developer Key"

# 4. スクリプト実行権限設定
make setup

# 5. ファイル監視ツール（推奨）
brew install fswatch
```

## 毎回実行するコマンド

### 通常開発

```bash
make build      # ビルドのみ
make run        # ビルド・実行
make watch      # ファイル監視・自動ビルド（推奨）
```

### デバッグ・トラブル時

```bash
make debug      # デバッグビルド
make clean      # クリーンアップ
```

### 直接実行（高速）

```bash
./build.sh      # 高速ビルド
./build.sh --run # ビルド・実行
./debug.sh      # デバッグ
./watch.sh      # ファイル監視
```

## VS Code ショートカット

- **Cmd+Shift+B**: ビルド・実行
- **Cmd+Shift+D**: デバッグ

## トラブルシューティング

```bash
# SDK確認
find ~/Library/Application\ Support/Garmin/ConnectIQ/Sdks -name "connectiq-sdk-mac-*"

# デバッグログ
./debug.sh && tail -f debug.log

# キー確認
ls -la developer_key
```

## 参考リンク

- [Garmin Connect IQ](https://developer.garmin.com/connect-iq/)
- [Monkey C API](https://developer.garmin.com/connect-iq/api-docs/)
