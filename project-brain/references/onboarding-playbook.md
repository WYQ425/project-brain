# Onboarding Playbook

Use this reference when initializing or repairing `AI-BRAIN/` for an unfamiliar repo.

## Goal

Produce a **light, correct, immediately useful first-pass project brain**.

The goal is not exhaustive documentation.
The goal is to make the next task start faster and with fewer wrong assumptions.

## Stop condition

The first onboarding pass is good enough when:
- the stack is identified
- the main entry points or services are identified
- the main test/build commands are identified if visible
- the current best next step is written in `NOW.md`
- major subsystems have module notes only when clearly justified
- no speculative architecture claims were written

## Phase 1: quick scan

Start with the smallest set of high-signal files you can find:
- `README*`
- `CLAUDE.md`
- `AGENTS.md`
- `package.json`
- `pyproject.toml`
- `Cargo.toml`
- `go.mod`
- `pom.xml`
- top-level `docs/`
- top-level app/service directories
- deployment files such as Docker, compose, infra, CI, or platform config

Look for:
- runtime and framework
- app or service boundaries
- commands for dev, build, test, lint, run, deploy
- database or queue dependencies
- package manager and workspace structure

## Phase 2: identify the operating shape of the repo

Capture only what is directly visible.

### Stack
Identify things like:
- language(s)
- framework(s)
- package manager
- monorepo vs single app
- frontend/backend/services/worker split

### Entry points
Identify:
- app bootstrap files
- server main files
- CLI entrypoints
- scheduler/worker start files
- UI entry routes if obvious

### Test/build surface
Identify:
- test commands
- lint/typecheck/build commands
- where CI appears to run from
- whether tests are sparse, rich, or unclear

### Deployment surface
Identify if visible:
- docker images
- cloud config
- infra directories
- environment assumptions
- migrations or release steps

## Phase 3: seed `AI-BRAIN/`

### `NOW.md`
Write:
- current phase: usually `think` or `plan` on first onboarding
- current focus: first-pass repo understanding
- done in this round: quick scan findings
- exact next step: the highest-value next repo investigation or implementation step
- blockers or risks: unknown areas, missing docs, unclear commands
- relevant modules: only the major visible subsystems

### `HANDOFF.md`
Write only enough to help the next session continue quickly:
- what was mapped
- what remains unclear
- what should be checked next
- which files are best to read first

### `DECISIONS.md`
Seed only with decisions that are already explicit and visible, for example:
- framework already chosen
- monorepo structure already chosen
- deployment platform already baked into the repo

Do not convert mere observations into "decisions" unless the repo clearly reflects a settled choice.

### `RULES.md`
Seed only with verified constraints, such as:
- explicit repo conventions in `AGENTS.md` or `CLAUDE.md`
- migration safety requirements
- folder placement rules
- mandatory commands or workflows

### `PITFALLS.md`
Usually starts empty.
Add only if onboarding reveals a trap that is already visible, such as:
- generated files that should not be edited
- deceptive entry points
- stale docs that conflict with code

### `LESSONS.md`
Usually starts empty or nearly empty.
Only add if the first-pass repo exploration already produced a reusable insight.

### `MODULES/*.md`
Create module notes only for major areas that are both visible and likely to matter again.

Good examples:
- `frontend.md`
- `backend.md`
- `auth.md`
- `worker.md`
- `deploy.md`
- `data-pipeline.md`

Bad examples:
- tiny helper folders
- one-off scripts unless central to the product
- modules created purely because the template exists

## Module creation heuristic

Create a module note when at least two of these are true:
- the area has its own purpose or boundary
- it has several important files or directories
- it has its own interfaces or contracts
- future work will likely revisit it
- misunderstanding it would cause costly mistakes

If not, keep the summary in top-level files for now.

## What not to do

Do not:
- invent architecture details
- guess runtime behavior from folder names alone
- create a module file for every directory
- fill every template section just because it exists
- duplicate large chunks of the README verbatim
- pretend something is verified when it is not

## Confidence labeling

When certainty is low, write it that way.

Prefer:
- "appears to use"
- "visible entry point seems to be"
- "test command not yet verified"

Avoid:
- confident but unsupported claims

## Minimal first-pass checklist

Use this checklist before stopping onboarding:
- stack identified
- primary repo shape identified
- best-known entry point(s) noted
- visible test/build surface noted
- `NOW.md` has a concrete next step
- `HANDOFF.md` lets another agent continue
- no speculative claims were recorded as facts

## Repair mode

If `AI-BRAIN/` already exists but looks stale or inconsistent:
1. read the existing brain first
2. compare it against verified repo evidence
3. correct obvious drift
4. keep durable history where useful
5. avoid rewriting everything unless the structure is badly broken

Prefer targeted repair over full regeneration.

## Output standard

A good first-pass onboarding result should feel like:
- concise
- cautious
- navigable
- ready for the next real task

If the next agent can become productive in a few minutes, the onboarding pass worked.
