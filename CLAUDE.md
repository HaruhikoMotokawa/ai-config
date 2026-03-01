# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

**ai-config** is a distribution template for Claude Code configurations. It provides reusable slash commands, subagents, and skills across three independent categories (SDD, Flutter, Git). Users run `install.sh` to copy these configurations into their projects' `.claude/` directory.

## Installation Commands

```bash
# Install all categories to the current directory
./install.sh

# Install specific categories only
./install.sh --category sdd,git

# Install to a different target project
./install.sh --target ~/projects/my-app

# Preview what would be copied (no changes made)
./install.sh --dry-run

# Backup existing files before overwriting
./install.sh --backup
```

Files are copied into `.claude/` in the target project:
- `{category}/commands/*.md` → `.claude/commands/`
- `{category}/agents/*.md` → `.claude/agents/`
- `{category}/skills/*/` → `.claude/skills/`

There is no build step, test suite, or compilation process — this is a pure configuration template repository.

## Repository Structure

Three independent, installable categories:

```
{category}/
  commands/   # Slash commands (user-invocable via /command-name)
  agents/     # Subagents (invoked automatically by Claude)
  skills/     # Reference documentation (not user-invocable; loaded automatically)
```

### Category Responsibilities

- **sdd/** — Specification-Driven Development: spec authoring, review, and lifecycle enforcement
- **flutter/** — Flutter/Dart development: widget scaffolding, test generation, Clean Architecture guidance
- **git/** — Git workflows: Conventional Commits, PR creation and review checklists

## File Format Conventions

### Commands (`commands/*.md`)
YAML frontmatter (`description`, `argument-hint`, `allowed-tools`) followed by step-by-step instructions. Commands are user-invocable via `/command-name`.

### Agents (`agents/*.md`)
YAML frontmatter (`name`, `description`, `model`, `color`, `tools`) followed by role definition, responsibilities, and output format. Agents are invoked by Claude when the context matches their `description`.

### Skills (`skills/*/SKILL.md`)
YAML frontmatter (`name`, `description`, `version`, `user-invocable: false`) followed by reference documentation (conventions, patterns, rules). Skills are loaded automatically during command/agent execution — never directly invoked by users.

## Naming Conventions

File prefixes are used to prevent name collisions when installing multiple categories:
- SDD: `sdd-`, `spec-`
- Flutter: `flutter-`, `dart-`
- Git: `commit`, `pr-`, `git-`

## Key Domain Rules Encoded in Skills

**SDD spec lifecycle:** `draft` → `review-requested` → `approved` → `in-implementation` → `implemented`. No implementation begins until a spec is `approved`. Acceptance criteria must use Given/When/Then format.

**Flutter:** Feature-first Clean Architecture (data/domain/presentation layers). Always use `const` constructors and `{super.key}`. Riverpod for state management (`ref.watch` in `build()` only, `ref.read` in callbacks). Use `package:` imports across directories.

**Git:** Conventional Commits format — `{type}({scope}): {subject}` with imperative mood, max 72 chars. Breaking changes require `!` suffix and `BREAKING CHANGE:` footer.

## Customization After Installation

The PR checklist at `git/skills/pr-checklist/checklist.md` is explicitly intended to be customized per project after installation. All other installed files can also be modified freely — changes to the installed copies do not affect this template repository.
