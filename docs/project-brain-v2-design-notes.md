# project-brain v2 Design Notes

This is the English companion summary for the full design document.

For the original detailed write-up, see:
- `../project-brain-v2-设计说明.md`

## Summary

`project-brain v2` is designed as a **repo-local truth source layer** for multi-session coding work.

It is responsible for:
- current state tracking (`NOW.md`)
- cross-session and cross-agent handoff (`HANDOFF.md`)
- long-lived decision indexing (`DECISIONS.md`)
- ADR support (`ADR/`)
- durable rules (`RULES.md`)
- pitfalls (`PITFALLS.md`)
- lessons learned (`LESSONS.md`)
- subsystem notes (`MODULES/`)

## Main design choices

- keep top-level files short and high-signal
- push detail into module notes and ADRs
- read narrowly instead of loading every note every time
- favor project-scoped truth over tool-local memory
- separate truth source from workflow continuity and memory tooling

## Why this matters

Without a repo-local project brain, important context often lives only in:
- chat history
- short-term agent memory
- temporary notes
- one person's head

That makes handoff expensive and repeated mistakes more likely.

A repo-local `AI-BRAIN/` makes the working truth visible, reviewable, and portable.
