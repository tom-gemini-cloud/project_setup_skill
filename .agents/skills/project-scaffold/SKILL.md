---
name: project-scaffold
description: Create or update portable AI coding agent project setup files. Use when asked to set up AGENTS.md, CLAUDE.md, GEMINI.md, .agents/skills, .claude/skills mirrors, context folders, agent-focused .gitignore rules, or cross-tool instructions for Codex, Claude Code, Antigravity, and OpenCode.
---

# Project Scaffold

## Core Rule

Keep `AGENTS.md` and `.agents/skills/` as the canonical source of truth unless the user explicitly asks for a tool-specific setup. Treat `CLAUDE.md`, `GEMINI.md`, `.claude/skills/`, and other tool-specific files as adapters or generated mirrors.

Do not create any `.agents/skills/<name>/SKILL.md` unless the user explicitly requests that skill, or an existing user-authored skill is being preserved or merged. Repo names, project topics, folder names, README descriptions, and inferred purpose are not permission to create a skill. The scaffold may create `.agents/skills/` as empty canonical storage by default.

## Workflow

1. Inspect the repository before editing. Check existing instruction files, skill folders, `.gitignore`, `scripts/`, and whether the worktree already has user changes.
2. Preserve existing project-specific content. Merge into existing files rather than replacing them unless the user asks for a clean scaffold.
3. Create or update the portable layout:
   - `AGENTS.md` for canonical agent instructions.
   - `.agents/skills/` for canonical skills. Leave it empty unless skills already exist or the user explicitly asks to create one.
   - `scripts/mirror-skills.sh` and `scripts/mirror-skills.ps1` so the Claude Code mirror is one command.
   - `CLAUDE.md` as a small Claude Code adapter using `@AGENTS.md`.
   - `GEMINI.md` only for Antigravity-specific additions or overrides.
   - `context/`, `projects/`, `templates/`, `outputs/`, and `README.md` when setting up a full project skeleton.
4. Configure `.gitignore` so generated outputs, local mirrors (`.claude/skills/`), secrets, and local tool state are ignored. Do not globally ignore PDFs or Office files, because `projects/*/references/` may need to version source documents.
5. For Claude-native skill discovery, mirror whole skill folders from `.agents/skills/` into `.claude/skills/` only when needed. Use `scripts/mirror-skills.sh` (or `.ps1`); it copies the whole folder including scripts, references, templates, and assets.
6. Validate after editing:
   - Confirm `AGENTS.md` exists and is non-empty.
   - Confirm `.agents/skills/` exists when the scaffold includes canonical skill storage.
   - For each existing skill directory in `.agents/skills/*`, confirm `SKILL.md` exists and starts with valid frontmatter (`name:` and `description:`). Zero skills is valid.
   - If `.claude/skills/` exists, run `diff -r .agents/skills .claude/skills` and re-run the mirror script if there is drift.
   - Run `git status` and `git diff --stat` to review changes; flag any untracked files the user may have missed.

## Decision Rules

- If the user wants portability across agents, make `AGENTS.md` and `.agents/skills/` canonical.
- If the user explicitly wants a Claude-first repo, use `CLAUDE.md` and `.claude/skills/` as canonical and create `AGENTS.md` as the adapter for other tools.
- OpenCode and Codex read `AGENTS.md` natively, so no adapter file is required for them. Only create `CLAUDE.md` (Claude Code) and `GEMINI.md` (Antigravity) when those tools need their own behavior.
- Only include the AGENTS.md "Context Files" section if the corresponding `context/*.md` files actually exist or will be created in the same change. Do not invent references to files that are not there.
- Only list project-specific skills in `AGENTS.md` when those skills actually exist. If none exist, state that no project-specific skills are defined yet.
- If a tool's current behavior is uncertain or version-specific, avoid hard claims. Add wording such as "depending on version" and keep the canonical structure stable.
- If a skill mirror already exists, treat it as generated. Never edit `.claude/skills/`; copy changes back into `.agents/skills/` and re-run the mirror. Mirror only existing canonical skills; do not create placeholder or example skills for Claude.

## Templates

Read `references/templates.md` when creating or refreshing:

- `AGENTS.md`
- `CLAUDE.md`
- `GEMINI.md`
- `.gitignore`
- `scripts/mirror-skills.sh` and `scripts/mirror-skills.ps1`
- a `SKILL.md` starter only when the user explicitly asks to create a skill

Customize templates to the repository. Keep generated instructions concise and remove placeholders the user cannot act on.
