# ai-config

Claude Code 向け設定ファイル（スラッシュコマンド・サブエージェント・スキル）のテンプレートリポジトリ。

新規プロジェクト作成時に `install.sh` を実行することで、プロジェクトの `.claude/` ディレクトリに必要なファイルをコピーします。

## カテゴリ

| カテゴリ | 内容 | コマンド | エージェント | スキル |
|----------|------|:--------:|:------------:|:------:|
| `sdd` | Specification-Driven Development | 3 | 2 | 2 |
| `flutter` | Flutter/Dart 開発 | 3 | 2 | 2 |
| `git` | git/GitHub ワークフロー | 3 | 0 | 2 |

## インストール

### 全カテゴリ（カレントディレクトリ）

```bash
/path/to/ai-config/install.sh
```

### カテゴリを絞る

```bash
./install.sh --category sdd,git
./install.sh --category flutter
```

### インストール先を指定

```bash
./install.sh --target ~/projects/my-app
```

### 確認のみ（ドライラン）

```bash
./install.sh --dry-run
```

### 既存ファイルをバックアップして上書き

```bash
./install.sh --backup
```

## オプション

| オプション | 短縮 | 説明 |
|-----------|------|------|
| `--category` | `-c` | カテゴリ（カンマ区切り）。省略時は全カテゴリ |
| `--target` | `-t` | インストール先ディレクトリ。省略時はカレントディレクトリ |
| `--dry-run` | `-n` | ファイルを書かずにコピー対象を表示する |
| `--backup` | `-b` | 既存ファイルを `.bak.YYYYMMDD_HHMMSS` でバックアップ |
| `--force` | `-f` | 確認なしで既存ファイルを上書き |

## コピー先

| ソース | コピー先 |
|--------|----------|
| `{category}/commands/*.md` | `.claude/commands/` |
| `{category}/agents/*.md` | `.claude/agents/` |
| `{category}/skills/*/` | `.claude/skills/` |

## 含まれるファイル

詳細は [CATALOG.md](CATALOG.md) を参照。

### SDD カテゴリ

#### コマンド
- `/sdd-spec <feature-name>` — 仕様書ドラフトを作成
- `/sdd-init` — プロジェクトに SDD ディレクトリ構造をセットアップ
- `/sdd-review [spec-file]` — 仕様書をレビューして承認可否を判定

#### エージェント
- `spec-writer` — 仕様書の作成・拡充を支援
- `spec-reviewer` — 仕様書の完全性・実装可能性を評価

#### スキル
- `sdd-conventions` — SDD のルールとワークフロー（Claude 自動参照）
- `spec-template` — 仕様書テンプレート（feature / API）

### Flutter カテゴリ

#### コマンド
- `/flutter-widget <WidgetName> [stateless|stateful]` — ウィジェットとテストを生成
- `/flutter-test <path>` — 既存コードのテストを生成
- `/flutter-l10n <key> <text>` — ARB ファイルにローカライゼーションキーを追加

#### エージェント
- `flutter-reviewer` — Flutter/Dart コードの品質・パフォーマンスをレビュー
- `dart-analyzer` — 型安全性・null 安全性の詳細分析

#### スキル
- `flutter-conventions` — Flutter/Dart コーディング規約（Claude 自動参照）
- `flutter-architecture` — Clean Architecture + Riverpod パターン集

### git/GitHub カテゴリ

#### コマンド
- `/commit` — Conventional Commits 形式でコミットを作成
- `/pr-create` — 構造化された PR 説明文を生成して PR を作成
- `/pr-review [pr-number]` — PR をチェックリストで評価してレビューを投稿

#### スキル
- `commit-conventions` — Conventional Commits 規約（Claude 自動参照）
- `pr-checklist` — PR マージ前チェックリストの評価ルール

## カスタマイズ

インストール後にコピーされたファイルはプロジェクト固有に編集できます。
このリポジトリへの変更は既存インストールには影響しません（再実行するまで）。

`git/skills/pr-checklist/checklist.md` はプロジェクトの要件に合わせて編集してください。

## 更新

```bash
cd /path/to/ai-config
git pull
./install.sh --target /path/to/project --backup
```
