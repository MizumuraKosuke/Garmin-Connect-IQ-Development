# Garmin Connect IQ Development

シンプルなGarmin WatchFace/App開発環境です。

## クイックスタート

```bash
# 1. SDK インストール
curl -O https://developer.garmin.com/downloads/connect-iq/sdk-manager/connectiq-sdk-manager.dmg
# dmgを実行してSDK Managerをインストール、SDKとデバイスをダウンロード

# 2. VS Code拡張機能
code --install-extension garmin.monkey-c

# 3. 開発者キー生成
# VS Codeのコマンドパレット (Cmd+Shift+P) → "Monkey C: Generate a Developer Key"

# 4. 開発開始
make setup && make dev
```

## 日常の開発コマンド

```bash
make build      # ビルド
make run        # ビルド・実行
make debug      # デバッグビルド
make watch      # ファイル監視・自動ビルド
make clean      # クリーンアップ
```

または直接実行:

```bash
./build.sh      # 高速ビルド
./build.sh --run # ビルド・実行
./debug.sh      # デバッグ
./watch.sh      # ファイル監視
```

## VS Code ショートカット

- **Cmd+Shift+B**: ビルド・実行
- **Cmd+Shift+D**: デバッグ

## プロジェクト構造

```
garmin-app/
├── source/              # Monkey Cソースコード
├── resources/           # 文字列、画像、レイアウト
├── manifest.xml         # アプリ設定
├── monkey.jungle        # プロジェクト設定
├── developer_key        # 開発者キー
├── build.sh            # ビルドスクリプト
├── dev.sh              # 開発サーバー
└── .vscode/            # VS Code設定
```

## ファイル監視

```bash
# 自動リビルド（推奨）
brew install fswatch
make watch
```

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