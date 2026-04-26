---
name: project-brain
description: Initialize, repair, and maintain a repo-local AI-BRAIN for coding projects. Use when onboarding a repo, resuming work, handing off between Claude/Codex/subagents, or recording project state, decisions, rules, pitfalls, lessons, ADRs, and module notes.
---

# Project Brain

Use this skill to create and maintain a **repo-local, agent-shared project brain** under `AI-BRAIN/`.

`AI-BRAIN/` is the written truth source for a coding project.

- `gstack` handles workflow continuity and execution rhythm
- recent-memory tools handle short-range recall
- compilers/distillers handle long-range pattern extraction
- **`AI-BRAIN/` holds the repo-visible truth that every agent can read**

If tool memory and `AI-BRAIN/` conflict, **trust `AI-BRAIN/` first** unless the repo files are obviously stale and can be corrected from verified evidence.

## When to use

Use this skill when:
- starting a new coding project
- onboarding an unfamiliar repo
- resuming work after a break
- handing off between Claude, Codex, or subagents
- updating project decisions, rules, pitfalls, lessons, or module notes
- creating a repo-local source of truth for multi-agent work
- reducing repeated re-explanations across sessions

## What this skill manages

This skill manages the following structure:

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

## Core operating model

### 1. `AI-BRAIN/` is the project truth source

Use it for facts the next session or next agent must know without asking again.

### 2. Keep top-level files short and high-signal

Put summaries and current state at the top level.
Push deeper detail into:
- `MODULES/*.md`
- `ADR/*.md`

### 3. Read narrowly

Do **not** load every module and every ADR for every task.

Read:
- `NOW.md`
- `HANDOFF.md`
- `DECISIONS.md`
- `RULES.md`
- `PITFALLS.md`
- only the relevant `MODULES/*.md`
- only the relevant ADR files when a task touches the decision

### 4. Project scope beats global contamination

Everything inside `AI-BRAIN/` is project-scoped unless explicitly marked as cross-project guidance.
Do not import rules from another repo just because they worked elsewhere.

## Startup procedure

Before coding work:

1. Read `AI-BRAIN/NOW.md`
2. Read `AI-BRAIN/HANDOFF.md`
3. Read `AI-BRAIN/DECISIONS.md`
4. Read `AI-BRAIN/RULES.md`
5. Read `AI-BRAIN/PITFALLS.md`
6. Read only the relevant files under `AI-BRAIN/MODULES/`
7. Read linked ADR files only if the task touches those decisions

Then:
- if execution continuity tooling exists, restore the working context
- if recent-memory tooling exists, search it **after** reading `AI-BRAIN/`
- if the repo is unfamiliar, perform light onboarding from existing project files before acting

For file-boundary rules and promotion logic, read:
- `references/brain-rules.md`

For first-pass repo initialization or repair, read:
- `references/onboarding-playbook.md`

## Completion procedure

After finishing meaningful work:

1. Update `AI-BRAIN/NOW.md`
2. Update `AI-BRAIN/HANDOFF.md` if another agent/session may continue next
3. If a new long-lived decision was made, update `AI-BRAIN/DECISIONS.md`
4. If the decision is major, also create or update an ADR under `AI-BRAIN/ADR/`
5. If a durable constraint emerged, update `AI-BRAIN/RULES.md`
6. If a new pitfall or repeated mistake was found, update `AI-BRAIN/PITFALLS.md`
7. Append reusable takeaways to `AI-BRAIN/LESSONS.md`
8. If module-specific knowledge changed, update the relevant `AI-BRAIN/MODULES/*.md`

If unsure where knowledge belongs, read:
- `references/brain-rules.md`

## Initialization procedure

If `AI-BRAIN/` does not exist or is incomplete:

1. Create:
   - `AI-BRAIN/`
   - `AI-BRAIN/ADR/`
   - `AI-BRAIN/MODULES/`
2. Copy the templates from this skill into the repo
3. Seed the initial content lightly from available project sources such as:
   - `README*`
   - `CLAUDE.md`
   - `AGENTS.md`
   - `package.json`
   - `pyproject.toml`
   - `Cargo.toml`
   - `go.mod`
   - docs directories
   - top-level app/service folders
4. Keep the initial draft concise; prefer incomplete-but-correct over verbose speculation

Template files are located at:
- `templates/NOW.md`
- `templates/HANDOFF.md`
- `templates/DECISIONS.md`
- `templates/RULES.md`
- `templates/PITFALLS.md`
- `templates/LESSONS.md`
- `templates/ADR/_template.md`
- `templates/MODULES/_template.md`

Reference files are located at:
- `references/brain-rules.md`
- `references/onboarding-playbook.md`

## Onboarding an unfamiliar repo

When the repo is unfamiliar, generate a light first-pass project brain:

1. Identify stack, entrypoints, core services, test commands, and deployment surfaces
2. Seed `NOW.md` with the current phase and best-known next step
3. Seed `MODULES/*.md` only for the major subsystems already visible
4. Seed `RULES.md` only with verified repo conventions
5. Seed `DECISIONS.md` only with explicit, observable decisions

Do not invent architecture details that are not supported by the repo.
For a detailed onboarding checklist and stopping criteria, read:
- `references/onboarding-playbook.md`

## Writing rules

### Keep `NOW.md` actionable

`NOW.md` should always answer:
- What phase is the project in?
- What is the current focus?
- What was just completed?
- What is in progress?
- What exactly should happen next?
- What should not be retried blindly?

### Use `HANDOFF.md` for cross-agent continuity

`HANDOFF.md` should make another agent productive in minutes, not after a full re-onboarding.
Record:
- what changed
- what was verified
- what was not verified
- open risks
- exact next action
- files to read first

### Use ADRs for major decisions

Create an ADR when a decision is likely to matter later, especially for:
- architecture boundaries
- data model choices
- API style choices
- auth/security direction
- deployment/runtime decisions
- irreversible migrations or vendor selection

Keep `DECISIONS.md` as the index/summary and ADRs as the full record.

### Promote repeated mistakes

Use this upgrade path:
- one-off trap -> `PITFALLS.md`
- repeated trap -> `RULES.md`
- reusable takeaway -> `LESSONS.md`
- major tradeoff -> `DECISIONS.md` + ADR if warranted

See `references/brain-rules.md` when the boundary is unclear.

### Prefer bullets over essays

Write for future scanning, not literary completeness.

## Integration rules

### With execution workflow tools
- use them for restore / planning / review / testing / shipping
- sync the resulting truth back into `AI-BRAIN/`

### With recent-memory tools
- use them for short-range recall
- do not treat them as the only source of truth

### With knowledge compilers or distillers
- compile patterns from sessions and logs
- sync durable outputs back into:
  - `RULES.md`
  - `DECISIONS.md`
  - `PITFALLS.md`
  - `LESSONS.md`

### With subagents
- every substantial handoff should be written into `HANDOFF.md` or `NOW.md`
- do not rely on parent-session transcript access as the only bridge

## Example triggers

- "Initialize a project brain for this repo"
- "Set up AI-BRAIN for this project"
- "Repair the project brain structure"
- "Before continuing, load the project brain"
- "Write a handoff for Codex"
- "Update the project brain after this task"
- "Create ADRs for our architectural decisions"

## Important principle

The goal is not to create more notes.
The goal is to make the next session and the next agent require fewer explanations while staying aligned with the repo truth.
