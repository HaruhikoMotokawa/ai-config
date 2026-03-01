# CLAUDE.ja.md（日本語版）

> このファイルは人間向けの参照用です。Claude Code が自動的に読み込む設定ファイルは `CLAUDE.md`（英語版）のみです。

---

## 概要

**ai-config** は Claude Code 向けの設定テンプレートリポジトリです。スラッシュコマンド・サブエージェント・スキルを3つのカテゴリ（SDD・Flutter・Git）にまとめており、`install.sh` を実行することで対象プロジェクトの `.claude/` ディレクトリにコピーして使います。

## インストールコマンド

```bash
# すべてのカテゴリをカレントディレクトリにインストール
./install.sh

# 特定カテゴリのみインストール
./install.sh --category sdd,git

# 別のプロジェクトへインストール
./install.sh --target ~/projects/my-app

# コピー内容を確認するだけ（実際には何もしない）
./install.sh --dry-run

# 上書き前に既存ファイルをバックアップ
./install.sh --backup
```

コピー先は対象プロジェクトの `.claude/` 以下：
- `{カテゴリ}/commands/*.md` → `.claude/commands/`
- `{カテゴリ}/agents/*.md` → `.claude/agents/`
- `{カテゴリ}/skills/*/` → `.claude/skills/`

ビルドやテスト、コンパイルは一切不要です。純粋な設定テンプレートリポジトリです。

## リポジトリ構造

独立した3つのカテゴリで構成されています：

```
{カテゴリ}/
  commands/   # スラッシュコマンド（ユーザーが /コマンド名 で呼び出す）
  agents/     # サブエージェント（Claude が文脈に応じて自動起動する）
  skills/     # 参照ドキュメント（ユーザー呼び出し不可・自動参照）
```

### 各カテゴリの役割

- **sdd/** — 仕様駆動開発（SDD）: 仕様書の作成・レビュー・ライフサイクル管理
- **flutter/** — Flutter/Dart 開発: ウィジェット雛形生成、テスト生成、クリーンアーキテクチャのガイダンス
- **git/** — Git ワークフロー: Conventional Commits 形式のコミット・PR 作成とレビューチェックリスト

## ファイル形式のルール

### コマンド（`commands/*.md`）
YAML フロントマター（`description`・`argument-hint`・`allowed-tools`）に続いて手順を記述。ユーザーが `/コマンド名` で直接呼び出せます。

### エージェント（`agents/*.md`）
YAML フロントマター（`name`・`description`・`model`・`color`・`tools`）に続いて役割・責務・出力形式を記述。`description` に一致する文脈で Claude が自動的に起動します。

### スキル（`skills/*/SKILL.md`）
YAML フロントマター（`name`・`description`・`version`・`user-invocable: false`）に続いて規約やパターンなどの参照情報を記述。コマンド・エージェントの実行中に自動参照されます。ユーザーが直接呼び出すことはできません。

## 命名規則

複数カテゴリをインストールしたときのファイル名衝突を防ぐため、プレフィックスを使い分けています：
- SDD: `sdd-`、`spec-`
- Flutter: `flutter-`、`dart-`
- Git: `commit`、`pr-`、`git-`

## スキルに組み込まれた主なルール

**SDD 仕様ライフサイクル：** `draft` → `review-requested` → `approved` → `in-implementation` → `implemented`。仕様が `approved` になるまで実装に着手しない。受け入れ条件は必ず Given/When/Then 形式で記述する。

**Flutter：** フィーチャーファーストのクリーンアーキテクチャ（data / domain / presentation レイヤー）。`const` コンストラクタと `{super.key}` を常に使用。状態管理は Riverpod（`ref.watch` は `build()` 内のみ、`ref.read` はコールバック内で使用）。ディレクトリをまたぐ import は `package:` 形式を使用。

**Git：** Conventional Commits 形式 — `{type}({scope}): {subject}`（命令形・72文字以内）。破壊的変更には `!` サフィックスと `BREAKING CHANGE:` フッターを追加。

## インストール後のカスタマイズ

`git/skills/pr-checklist/checklist.md` はプロジェクトごとに編集することが推奨されています。インストール済みのファイルはすべて自由に変更できます（テンプレートリポジトリには影響しません）。
