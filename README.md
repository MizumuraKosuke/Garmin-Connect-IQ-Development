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
make watch      # 開発サーバー起動・ファイル監視・自動ビルド（推奨）
```

### その他コマンド

```bash
make run        # 開発サーバー起動・ビルド・実行（一度だけ実行したい時）
make dev        # 開発サーバーのみ（シミュレーター起動・初回ビルド）
make build      # ビルドのみ（実行せずファイル生成のみ確認したい時）
make debug      # デバッグビルド（エラー調査・詳細ログが必要な時）
make clean      # クリーンアップ（ビルドエラー・キャッシュ問題の時）
```

### 直接実行（高速）

```bash
./dev.sh        # 開発サーバー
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
