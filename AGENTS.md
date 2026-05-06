# Project: Agent Project Setup

A portable project structure for AI coding agents. Version-controlled so it can be reused, audited, and improved over time.

## Working Agreements

- Ask before deleting files or making destructive changes.
- Plan before executing on multi-step tasks.
- Keep responses concise and avoid unnecessary preamble.
- If a brief is unclear, ask one targeted question rather than guessing.

## Skills

Skills live in `.agents/skills/`. Load the relevant `SKILL.md` when the task matches:

- `.agents/skills/project-scaffold/SKILL.md` — create or update portable AI agent project setup files.

If `.claude/skills/` exists, treat it as a generated mirror of `.agents/skills/`. Refresh it with `./scripts/mirror-skills.sh` (or `./scripts/mirror-skills.ps1` on Windows).

OpenCode and Codex read `AGENTS.md` natively — no adapter file is required for them.

## Project Structure

- `.agents/skills/` — canonical skills (source of truth)
- `scripts/` — helper scripts (skill mirror, etc.)
- `README.md` — setup and usage instructions
- `.gitignore` — keeps generated mirrors, outputs, and secrets out of version control

## Safety Rules

- Never commit credentials, API keys, or `.env` files.
- Confirm before running commands that modify infrastructure.
- Confirm before bulk file operations such as renames, moves, or deletes.
