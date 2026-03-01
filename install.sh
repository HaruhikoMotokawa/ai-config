#!/usr/bin/env bash
set -euo pipefail

# ============================================================
# ai-config install.sh
# Claude Code 設定ファイル（コマンド・エージェント・スキル）を
# 指定プロジェクトの .claude/ ディレクトリにコピーする
# ============================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEFAULT_TARGET="$(pwd)"
VALID_CATEGORIES=("sdd" "flutter" "git")
BACKUP_SUFFIX=".bak.$(date +%Y%m%d_%H%M%S)"

CATEGORIES=()
TARGET_DIR=""
DRY_RUN=false
BACKUP=false
FORCE=false

COPIED=0
SKIPPED=0

# ============================================================
# ヘルプ
# ============================================================
usage() {
  cat <<EOF
Usage: $(basename "$0") [OPTIONS]

Claude Code 設定ファイルをプロジェクトにコピーします。

OPTIONS:
  -c, --category <cats>   コピーするカテゴリ（カンマ区切り）。省略時は全カテゴリ
                          利用可能: sdd, flutter, git
  -t, --target <dir>      インストール先ディレクトリ（デフォルト: カレントディレクトリ）
  -n, --dry-run           実際にはコピーせず、対象ファイルを表示する
  -b, --backup            既存ファイルを .bak.YYYYMMDD_HHMMSS でバックアップしてから上書き
  -f, --force             確認なしに既存ファイルを上書き
  -h, --help              このヘルプを表示

EXAMPLES:
  # 全カテゴリをカレントディレクトリにインストール
  ./install.sh

  # SDD と git カテゴリのみを特定プロジェクトへ
  ./install.sh --category sdd,git --target ~/projects/my-app

  # 確認のみ（何がコピーされるか確認）
  ./install.sh --dry-run

  # 既存ファイルをバックアップして上書き
  ./install.sh --backup

COPY DESTINATIONS:
  {category}/commands/*.md   → .claude/commands/
  {category}/agents/*.md     → .claude/agents/
  {category}/skills/*/       → .claude/skills/
EOF
}

# ============================================================
# 引数パース
# ============================================================
parse_args() {
  while [[ $# -gt 0 ]]; do
    case "$1" in
      --category | -c)
        IFS=',' read -ra CATS <<< "$2"
        CATEGORIES+=("${CATS[@]}")
        shift 2
        ;;
      --target | -t)
        TARGET_DIR="$2"
        shift 2
        ;;
      --dry-run | -n)
        DRY_RUN=true
        shift
        ;;
      --backup | -b)
        BACKUP=true
        shift
        ;;
      --force | -f)
        FORCE=true
        shift
        ;;
      --help | -h)
        usage
        exit 0
        ;;
      *)
        echo "Unknown option: $1" >&2
        usage >&2
        exit 1
        ;;
    esac
  done

  [[ -z "$TARGET_DIR" ]] && TARGET_DIR="$DEFAULT_TARGET"
  [[ ${#CATEGORIES[@]} -eq 0 ]] && CATEGORIES=("${VALID_CATEGORIES[@]}")

  # カテゴリ検証
  for cat in "${CATEGORIES[@]}"; do
    local valid=false
    for vc in "${VALID_CATEGORIES[@]}"; do
      [[ "$cat" == "$vc" ]] && valid=true && break
    done
    if ! $valid; then
      echo "Invalid category: '$cat'. Valid categories: ${VALID_CATEGORIES[*]}" >&2
      exit 1
    fi
  done
}

# ============================================================
# ログ
# ============================================================
log() {
  if $DRY_RUN; then
    echo "[DRY-RUN] $*"
  else
    echo "$*"
  fi
}

# ============================================================
# ファイルコピー
# ============================================================
install_file() {
  local src="$1"
  local dst="$2"

  if [[ -f "$dst" ]]; then
    if $FORCE; then
      log "  OVERWRITE: $dst"
      $DRY_RUN || cp "$src" "$dst"
      COPIED=$((COPIED + 1))
    elif $BACKUP; then
      log "  BACKUP:    $dst -> ${dst}${BACKUP_SUFFIX}"
      log "  COPY:      $src -> $dst"
      if ! $DRY_RUN; then
        cp "$dst" "${dst}${BACKUP_SUFFIX}"
        cp "$src" "$dst"
      fi
      COPIED=$((COPIED + 1))
    else
      read -r -p "  Overwrite $(basename "$dst")? [y/N] " ans
      if [[ "$ans" =~ ^[Yy]$ ]]; then
        log "  COPY:      $src -> $dst"
        $DRY_RUN || cp "$src" "$dst"
        COPIED=$((COPIED + 1))
      else
        echo "  SKIP:      $dst"
        SKIPPED=$((SKIPPED + 1))
      fi
    fi
  else
    log "  COPY:      $src -> $dst"
    $DRY_RUN || cp "$src" "$dst"
    COPIED=$((COPIED + 1))
  fi
}

# ============================================================
# ディレクトリコピー（skills 用）
# ============================================================
install_dir() {
  local src="$1"   # skills/skill-name/
  local dst="$2"   # .claude/skills/skill-name/

  # 末尾スラッシュを除去して cp -r がディレクトリ自体をコピーするようにする
  local src_clean="${src%/}"

  if [[ -d "$dst" ]]; then
    if $FORCE; then
      log "  OVERWRITE_DIR: $dst"
      if ! $DRY_RUN; then rm -rf "$dst" && cp -r "$src_clean" "$(dirname "$dst")"; fi
      COPIED=$((COPIED + 1))
    elif $BACKUP; then
      log "  BACKUP_DIR:    $dst -> ${dst}${BACKUP_SUFFIX}"
      log "  COPY_DIR:      $src_clean -> $dst"
      if ! $DRY_RUN; then
        cp -r "$dst" "${dst}${BACKUP_SUFFIX}"
        rm -rf "$dst"
        cp -r "$src_clean" "$(dirname "$dst")"
      fi
      COPIED=$((COPIED + 1))
    else
      read -r -p "  Overwrite directory $(basename "$dst")/? [y/N] " ans
      if [[ "$ans" =~ ^[Yy]$ ]]; then
        log "  COPY_DIR:  $src_clean -> $dst"
        if ! $DRY_RUN; then rm -rf "$dst" && cp -r "$src_clean" "$(dirname "$dst")"; fi
        COPIED=$((COPIED + 1))
      else
        echo "  SKIP_DIR:  $dst"
        SKIPPED=$((SKIPPED + 1))
      fi
    fi
  else
    log "  COPY_DIR:  $src_clean -> $dst"
    $DRY_RUN || cp -r "$src_clean" "$(dirname "$dst")"
    COPIED=$((COPIED + 1))
  fi
}

# ============================================================
# カテゴリのコピー
# ============================================================
copy_category() {
  local category="$1"
  local source_base="$SCRIPT_DIR/$category"
  local target_base="$TARGET_DIR/.claude"

  if [[ ! -d "$source_base" ]]; then
    echo "Warning: category directory not found: $source_base" >&2
    return
  fi

  echo ""
  echo "=== $category ==="

  # commands/
  if [[ -d "$source_base/commands" ]]; then
    $DRY_RUN || mkdir -p "$target_base/commands"
    for src in "$source_base/commands/"*.md; do
      [[ -f "$src" ]] || continue
      local filename
      filename="$(basename "$src")"
      install_file "$src" "$target_base/commands/$filename"
    done
  fi

  # agents/
  if [[ -d "$source_base/agents" ]]; then
    $DRY_RUN || mkdir -p "$target_base/agents"
    for src in "$source_base/agents/"*.md; do
      [[ -f "$src" ]] || continue
      local filename
      filename="$(basename "$src")"
      install_file "$src" "$target_base/agents/$filename"
    done
  fi

  # skills/ (ディレクトリ単位)
  if [[ -d "$source_base/skills" ]]; then
    $DRY_RUN || mkdir -p "$target_base/skills"
    for skill_dir in "$source_base/skills/"/*/; do
      [[ -d "$skill_dir" ]] || continue
      local skill_name
      skill_name="$(basename "$skill_dir")"
      install_dir "$skill_dir" "$target_base/skills/$skill_name"
    done
  fi
}

# ============================================================
# メイン
# ============================================================
main() {
  parse_args "$@"

  echo "ai-config installer"
  echo "  Target:     $TARGET_DIR"
  echo "  Categories: ${CATEGORIES[*]}"
  $DRY_RUN && echo "  Mode:       DRY-RUN (no files will be written)"
  $BACKUP  && echo "  Mode:       BACKUP existing files before overwrite"
  $FORCE   && echo "  Mode:       FORCE overwrite without confirmation"

  if [[ ! -d "$TARGET_DIR" ]]; then
    echo "Error: target directory does not exist: $TARGET_DIR" >&2
    exit 1
  fi

  for category in "${CATEGORIES[@]}"; do
    copy_category "$category"
  done

  echo ""
  echo "Done. Copied: $COPIED, Skipped: $SKIPPED"

  if [[ $COPIED -gt 0 ]] && ! $DRY_RUN; then
    echo ""
    echo "Installed to $TARGET_DIR/.claude/"
    echo "  commands/  → use as /command-name in Claude Code"
    echo "  agents/    → Claude will use these as subagents automatically"
    echo "  skills/    → Claude will reference these skill files automatically"
  fi
}

main "$@"
