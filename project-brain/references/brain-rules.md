# Brain Rules

Use this reference when deciding **where project knowledge should live** inside `AI-BRAIN/`, what should be updated after a task, and what should stay out.

## When to read this file

Read this file when you need to answer questions like:
- Should this go into `NOW.md` or `HANDOFF.md`?
- Is this a `PITFALL`, a `RULE`, a `LESSON`, or a `DECISION`?
- Does this deserve an ADR?
- Should this be written at the top level or in a module note?
- What is the minimum useful update after a task?

## Core principle

Write the **smallest durable truth** that will save the next session or next agent from re-discovering the same context.

Do not write notes just because a file exists.
Do write the facts that future work would otherwise need to reconstruct.

## File boundary guide

### `NOW.md`
Use for the **current working state**.

Put here:
- current phase
- current focus
- what was just completed
- what is actively in progress
- exact next step
- blockers, risks, and things not to retry blindly

Do not put here:
- long historical narratives
- full decision rationale
- deep module internals

Update when:
- a meaningful task round ends
- the active focus changes
- the next step becomes clearer
- a blocker appears or is removed

### `HANDOFF.md`
Use for **cross-session or cross-agent continuity**.

Put here:
- what changed
- what was verified
- what was not verified
- open risks
- exact next action
- files the next agent should read first
- traps to avoid repeating immediately

Update when:
- another session or agent may continue the work
- you are pausing mid-stream
- a subagent finished substantial work
- a context switch would otherwise cost time

If nobody else needs the handoff, keep it short.

### `DECISIONS.md`
Use for **long-lived project choices**.

Put here:
- accepted architecture directions
- rejected options worth not re-litigating
- chosen tools, libraries, infra, or data patterns
- major tradeoffs that affect future work
- links to ADRs

Do not use it for:
- transient status
- one-off mistakes
- implementation details that belong in module notes

Update when:
- a choice is likely to matter later
- a previously open question is now settled
- a prior decision is superseded

### `ADR/*.md`
Use for **full decision records** when the summary in `DECISIONS.md` is not enough.

Create an ADR when the decision is:
- architectural
- hard to reverse
- likely to be questioned later
- broad enough to affect multiple modules
- important enough that alternatives should be preserved

Keep `DECISIONS.md` as the index. Keep ADRs as the detailed record.

### `RULES.md`
Use for **durable constraints** that agents should reliably follow.

Put here:
- coding or organization rules specific to the repo
- safety rules for deploy, migrations, data edits, or tests
- explicit maintainer constraints
- repeated pitfalls that have matured into stable rules

A good rule should answer:
- what always applies
- what never applies
- why the rule exists

Do not create rules for things that happened only once unless the cost of repetition is high.

### `PITFALLS.md`
Use for **mistakes and traps worth not repeating**.

Put here:
- hidden edge cases
- false assumptions that wasted time
- confusing failure modes
- warning signs that should trigger caution next time

A pitfall is usually narrower and less stable than a rule.
If the same pitfall repeats, promote it.

### `LESSONS.md`
Use for **reusable takeaways**.

Put here:
- heuristics that worked well
- approaches that reduced time or risk
- patterns that should be reused
- takeaways that are useful but not strict enough to become rules

Lessons are usually positive or neutral guidance.
Rules are stronger and more mandatory.

### `MODULES/*.md`
Use for **subsystem-specific knowledge**.

Put here:
- purpose of the module
- important entry points
- interfaces and contracts
- local constraints
- module-specific pitfalls
- next likely work in that area

Create a module note when:
- a subsystem is large enough to deserve its own page
- details would clutter the top-level files
- future work will revisit the area

Do not create module files for tiny or obviously temporary areas.

## Promotion path

Use this upgrade path consistently:

- one-off trap -> `PITFALLS.md`
- repeated trap -> `RULES.md`
- reusable heuristic -> `LESSONS.md`
- long-lived tradeoff -> `DECISIONS.md`
- major long-lived tradeoff -> `DECISIONS.md` + ADR

## Top-level vs module-level

Use top-level files for:
- project-wide truth
- cross-cutting constraints
- current global state
- decisions that affect multiple areas

Use `MODULES/*.md` for:
- subsystem-local details
- file-level or component-level contracts
- local pitfalls that do not matter globally

If a fact matters across several modules, keep a summary at the top level and details in the module note.

## Minimum useful update after a task

After meaningful work, prefer this minimum set:
1. update `NOW.md`
2. update `HANDOFF.md` if someone else may continue
3. update one of `PITFALLS.md` / `RULES.md` / `LESSONS.md` / `DECISIONS.md` only if the task actually produced durable knowledge
4. update a module note if the work changed subsystem understanding

Do not mechanically edit every file after every task.

## Quality bar

A good `AI-BRAIN` update is:
- short
- specific
- evidence-backed
- useful to the next session
- scoped to the project

A bad update is:
- vague
- speculative
- redundant with the repo itself
- copied from another project without validation
- so long that nobody will reread it

## Conflict rule

If tool memory, chat memory, and `AI-BRAIN/` disagree:
1. trust verified repo evidence first
2. then trust the corrected `AI-BRAIN/`
3. treat transient tool memory as secondary

The goal is stable repo-visible truth, not perfect note-taking.
