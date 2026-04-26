# Contributing

Issues and pull requests are welcome.

## Scope

This repository focuses on one thing: a repo-local project brain skill and the surrounding documentation for the four-layer architecture.

Please keep contributions aligned with that scope:
- improve the `project-brain` skill
- improve templates / references / installation scripts
- improve documentation around the four-layer model
- add examples that help real multi-session coding workflows

## Principles

- Prefer small, durable improvements over broad speculative additions
- Keep the skill focused; do not turn it into a giant all-in-one framework
- Keep top-level guidance concise and move details into focused docs when appropriate
- Preserve cross-platform installation clarity for Windows and Linux

## Development notes

- Main skill package lives in `project-brain/`
- Architecture docs live in `docs/`
- Helper install scripts live in `scripts/`

## Testing changes

Before proposing changes, sanity-check that:
- `project-brain/SKILL.md` still references valid files
- templates and references remain present
- installation examples still match the repo layout
