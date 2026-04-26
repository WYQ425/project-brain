# Four-Layer Architecture

This repository documents and packages a practical four-layer architecture for long-running coding work across Claude, Codex, and other coding agents.

## The four layers

### Layer 1 — `project-brain`
**Repo-local truth source layer**

This repo's main contribution.

Responsibilities:
- initialize and maintain `AI-BRAIN/`
- record current state, handoffs, decisions, rules, pitfalls, lessons, and module notes
- give every agent a shared repo-visible source of truth

### Layer 2 — workflow continuity layer
**Execution rhythm and checkpoint layer**

Typical responsibilities:
- restore current working state
- keep plan/build/review/test/ship flowing across sessions
- preserve checkpoint-like execution continuity

### Layer 3 — recent memory layer
**Short-range recall layer**

Typical responsibilities:
- recall recent sessions
- reduce repeated re-explanation
- help an agent remember what just happened recently

### Layer 4 — knowledge distillation layer
**Long-range pattern extraction layer**

Typical responsibilities:
- extract durable patterns from sessions and notes
- distill repeated lessons and stable rules
- feed long-lived insights back into the repo truth source

## Why separate the layers?

Because they solve different problems:
- `project-brain`: what the repo should permanently know
- workflow layer: how work keeps moving
- recent memory: what just happened
- distillation: what should become long-term guidance

Trying to collapse all of them into one giant skill usually creates a boundary mess.

## Why `project-brain` is the first layer

`project-brain` is intentionally the repo-local written truth source.
It is the most portable layer because it travels with the repo and can be read by Claude, Codex, subagents, and future sessions.

## Influences and references

This repository was shaped by ideas learned from and compared against other work in the ecosystem.

### Referenced repositories

- **affaan-m/everything-claude-code**
  - useful reference for memory persistence, continuous learning, and broader agent-harness workflow ideas
  - especially influential at the idea level around structured continuity, reusable patterns, and project-scoped context

- **ComposioHQ/awesome-claude-skills**
  - useful reference for skill anatomy, packaging, progressive disclosure, and ecosystem thinking
  - especially influential for treating a skill as a maintainable package rather than a single oversized markdown file

## What this repo is not

This repository is not trying to replace those projects.
Instead, it narrows the focus to a smaller, clearer unit:

> a repo-local project brain skill plus docs for the surrounding four-layer architecture

That narrower focus makes it easier to adopt, reason about, and port between environments.
