# Hermes-agent Docker 導入ガイド

このディレクトリは Hermes-agent を Docker で実行するための構成が含まれています。

## 構成ファイル

- `docker-compose.yml`: Docker コンテナの構成。
- `data/`: 設定、メモリ、APIキーなどの永続データが保存されます。
- `setup.ps1`: 初期設定（APIキーやモデルの選択）用。
- `chat.ps1`: 対話型チャットをターミナルで起動。
- `run.ps1`: Gatewayモード（ボット等）としてバックグラウンドで常駐。

## 使用方法

### 1. セットアップ
初回のみ以下のコマンドを実行してください。

```powershell
.\setup.ps1
```

セットアップウィザードが表示されます。ローカルの Ollama を利用する場合、以下の設定を入力してください：

- **Provider**: `Ollama` または `OpenAI Compatible`
- **Base URL**: `http://host.docker.internal:11434/v1`
- **Model ID**: `gemma4:e4b`
- **API Key**: 空欄（不要）

完了すると `./data/.env` などに設定が保存されます。終了するには `Ctrl+C` を押してください。

> [!TIP]
> Windowsのホスト側で動作している Ollama にコンテナからアクセスするために `host.docker.internal` を使用しています。

### 2. 実行（Gateway モード）
セットアップ完了後、エージェントをバックグラウンドで起動します。

```powershell
.\run.ps1
```

Gateway はポート `8642` で動作します。

### 3. その他の操作

- **ログの確認**:
  ```bash
  docker-compose logs -f
  ```
- **停止**:
  ```bash
  docker-compose down
  ```
- **チャットモード（CLI）**:
  一時的にCLIでチャットを行いたい場合：
  ```bash
  docker-compose run --rm hermes-agent chat
  ```

## ナレッジ管理

定常作業の自動化設計や運用知識の保存ルールは `knowledge/` 配下で管理します。

- ルール本体: `knowledge/RULES.md`
- 運用入口: `knowledge/README.md`
- テンプレート: `knowledge/templates/`

## プロジェクト管理

実行中プロジェクトの進捗とタスクは `Projects/` 配下で管理します。

- 運用入口: `Projects/README.md`
- テンプレート: `Projects/templates/`
- 初期プロジェクト例: `Projects/hermes-adoption/`
