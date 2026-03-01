# File Catalog

全ファイルとコピー先のマッピング一覧。

## SDD カテゴリ (`--category sdd`)

### コマンド → `.claude/commands/`

| ファイル | コピー先 | 説明 |
|---------|----------|------|
| `sdd/commands/sdd-spec.md` | `.claude/commands/sdd-spec.md` | 仕様書ドラフトを作成 |
| `sdd/commands/sdd-init.md` | `.claude/commands/sdd-init.md` | SDD ディレクトリ構造をセットアップ |
| `sdd/commands/sdd-review.md` | `.claude/commands/sdd-review.md` | 仕様書をレビュー |

### エージェント → `.claude/agents/`

| ファイル | コピー先 | 説明 |
|---------|----------|------|
| `sdd/agents/spec-writer.md` | `.claude/agents/spec-writer.md` | 仕様書作成支援エージェント |
| `sdd/agents/spec-reviewer.md` | `.claude/agents/spec-reviewer.md` | 仕様書レビューエージェント |

### スキル → `.claude/skills/`

| ディレクトリ | コピー先 | 説明 |
|------------|----------|------|
| `sdd/skills/sdd-conventions/` | `.claude/skills/sdd-conventions/` | SDD のルールと規約 |
| `sdd/skills/spec-template/` | `.claude/skills/spec-template/` | 仕様書テンプレート（feature / API） |

---

## Flutter カテゴリ (`--category flutter`)

### コマンド → `.claude/commands/`

| ファイル | コピー先 | 説明 |
|---------|----------|------|
| `flutter/commands/flutter-widget.md` | `.claude/commands/flutter-widget.md` | ウィジェット + テストを生成 |
| `flutter/commands/flutter-test.md` | `.claude/commands/flutter-test.md` | 既存コードのテストを生成 |
| `flutter/commands/flutter-l10n.md` | `.claude/commands/flutter-l10n.md` | ARB にローカライゼーションキーを追加 |

### エージェント → `.claude/agents/`

| ファイル | コピー先 | 説明 |
|---------|----------|------|
| `flutter/agents/flutter-reviewer.md` | `.claude/agents/flutter-reviewer.md` | Flutter コードレビューエージェント |
| `flutter/agents/dart-analyzer.md` | `.claude/agents/dart-analyzer.md` | Dart 型安全性分析エージェント |

### スキル → `.claude/skills/`

| ディレクトリ | コピー先 | 説明 |
|------------|----------|------|
| `flutter/skills/flutter-conventions/` | `.claude/skills/flutter-conventions/` | Flutter/Dart コーディング規約 |
| `flutter/skills/flutter-architecture/` | `.claude/skills/flutter-architecture/` | Clean Architecture + Riverpod パターン集 |

---

## git カテゴリ (`--category git`)

### コマンド → `.claude/commands/`

| ファイル | コピー先 | 説明 |
|---------|----------|------|
| `git/commands/commit.md` | `.claude/commands/commit.md` | Conventional Commits 形式でコミット |
| `git/commands/pr-create.md` | `.claude/commands/pr-create.md` | PR を作成 |
| `git/commands/pr-review.md` | `.claude/commands/pr-review.md` | PR をレビュー |

### スキル → `.claude/skills/`

| ディレクトリ | コピー先 | 説明 |
|------------|----------|------|
| `git/skills/commit-conventions/` | `.claude/skills/commit-conventions/` | Conventional Commits 規約 |
| `git/skills/pr-checklist/` | `.claude/skills/pr-checklist/` | PR チェックリスト（カスタマイズ推奨） |

---

## ファイル名衝突防止プレフィックス

各カテゴリのファイルは以下のプレフィックスを使用しています。

| カテゴリ | プレフィックス |
|----------|---------------|
| SDD | `sdd-`, `spec-` |
| Flutter | `flutter-`, `dart-` |
| git | `commit`, `pr-`, `git-` |
