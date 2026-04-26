# project-brain

A repo-local project brain skill for Claude, Codex, and other coding agents.

This repository packages the `project-brain` skill and explains the surrounding **four-layer architecture** for long-running coding work.

## What this repository contains

- `project-brain/` — the skill itself
- `docs/four-layer-architecture.md` — explanation of the four-layer model
- `docs/project-brain-v2-design-notes.md` — design summary for `project-brain v2`
- `scripts/install-project-brain.ps1` — Windows install script
- `scripts/install-project-brain.sh` — Linux install script

## The four layers

### 1. project-brain
Repo-local truth source.

### 2. workflow continuity layer
Checkpoint / restore / execution rhythm.

### 3. recent memory layer
Short-range session recall.

### 4. knowledge distillation layer
Long-range pattern extraction and feedback.

See:
- `docs/four-layer-architecture.md`

## Why this exists

Coding agents are strong at local reasoning but weak at durable project continuity across many sessions.

This repository focuses on one practical answer:

> keep the durable project truth inside the repo itself, in a structured `AI-BRAIN/`.

That makes it easier to:
- resume work after a break
- hand off between Claude and Codex
- reduce repeated explanations
- record decisions and pitfalls
- preserve module-specific context

## Skill contents

The `project-brain` skill manages this structure:

```text
AI-BRAIN/
  NOW.md
  HANDOFF.md
  DECISIONS.md
  RULES.md
  PITFALLS.md
  LESSONS.md
  ADR/
    _template.md
  MODULES/
    _template.md
```

## References and influences

This repo was shaped partly by ideas from:

- [affaan-m/everything-claude-code](https://github.com/affaan-m/everything-claude-code)
- [ComposioHQ/awesome-claude-skills](https://github.com/ComposioHQ/awesome-claude-skills)

Those repositories are broader than this one.
This project intentionally stays narrower: a focused repo-local project brain skill and the documentation around its role in a four-layer system.

## Install

### Windows

```powershell
./scripts/install-project-brain.ps1
```

### Linux

```bash
bash ./scripts/install-project-brain.sh
```

By default these scripts install the skill to:

- `~/.claude/skills/project-brain`
- `~/.codex/skills/project-brain`

On Windows, `~` maps to your user profile directory.

## Manual install

Copy the contents of `project-brain/` into:

- `~/.claude/skills/project-brain`
- `~/.codex/skills/project-brain`

Make sure the final layout looks like:

```text
project-brain/
  SKILL.md
  references/
  templates/
```

Do **not** accidentally create:

```text
project-brain/project-brain/
```

## License

MIT
