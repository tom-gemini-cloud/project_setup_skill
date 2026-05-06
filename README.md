# Agent Project Setup

A portable project structure for AI coding agents. Works with Claude Code, OpenAI Codex, Antigravity (Gemini), and OpenCode — `AGENTS.md` is the source of truth and Codex / OpenCode read it natively, so no per-tool adapter is needed for them.

## Running the skill

Invoke the `project-scaffold` skill in your AI tool to scaffold a new project. It will create `AGENTS.md`, `CLAUDE.md`, `.agents/skills/`, the mirror script, optional context folders, and a `.gitignore`. The scaffold leaves `.agents/skills/` empty unless you explicitly ask for a project-specific skill or existing skills are being preserved.

## Install globally in Codex

Ask Codex:

```text
Install the project-scaffold skill globally from GitHub repo tom-gemini-cloud/agent_project_setup at path .agents/skills/project-scaffold
```

Codex installs GitHub skills into its global skills directory by default. Restart Codex after installation so the skill is discovered in every project.

## Claude Code: mirror skills before use

Claude Code discovers skills under `.claude/skills/`, not `.agents/skills/`. Run the mirror script after cloning, and again whenever you edit a skill:

**bash / zsh**
```bash
./scripts/mirror-skills.sh
```

**PowerShell**
```powershell
./scripts/mirror-skills.ps1
```

`.claude/skills/` is gitignored. Edit `.agents/skills/` only.

## Conventions

Skill directory and `name:` values use lowercase kebab-case (e.g. `project-scaffold`) for cross-tool compatibility. The repository directory itself can use whatever case you like.

## Public repo contents

The installable skill source is:

```text
.agents/skills/project-scaffold/
  SKILL.md
  references/
    templates.md
```

Codex's built-in installer should use the GitHub repo/path command above.
