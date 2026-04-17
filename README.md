# OpenSpec Workflow Template

This repository is a reusable starter for OpenSpec-driven development with Codex. It is intended to be copied into new projects as a process template, not used as a finished application.

## Layout

- `src/`: application source code
- `tests/`: automated tests
- `docs/`: supporting documentation
- `openspec/`: specs, changes, and archived planning artifacts
- `.codex/skills/`: installed Codex workflow skills
- `Makefile`: standard entry points for OpenSpec and local verification

## Purpose

Use this repository to standardize:

- OpenSpec change management
- Codex collaboration rules
- BDD/TDD-oriented planning and execution
- shared `make` entry points across projects

## Good Fit / Not a Fit

This template is a good fit for teams or solo developers who want explicit change tracking, behavior-first planning, and a repeatable Codex workflow across repositories.

It is not a finished application scaffold and does not provide a language runtime, dependency manager, or production-ready build pipeline by itself.

## Working Style

1. Define or refine a change in `openspec/changes/`.
2. Validate the change with `openspec validate <change-id>`.
3. Implement code in `src/` and tests in `tests/`.
4. Archive completed work with `openspec archive <change-id> --yes`.

## Workflow Overview

```mermaid
flowchart TD
    A[Start a feature or change] --> B[Create or refine an OpenSpec change]
    B --> C[Write proposal, spec, and tasks]
    C --> D[Map scenarios to tests]
    D --> E[Write failing tests first]
    E --> F[Implement minimal code]
    F --> G[Run verification]
    G --> H[Archive the completed change]
```

## Common Commands

- `make spec-list`: list active OpenSpec changes
- `make spec-show CHANGE=<change-id>`: inspect a change
- `make spec-validate CHANGE=<change-id>`: validate a change
- `make spec-status CHANGE=<change-id>`: show artifact status
- `make spec-archive CHANGE=<change-id>`: archive a completed change
- `make verify`: run the repository verification entry points

## Reuse In Another Project

1. Copy this repository structure into the new project.
2. Run `openspec init --tools codex` if OpenSpec has not been initialized there yet.
3. Keep `AGENTS.md`, `Makefile`, and `docs/openspec-bdd-tdd-template.md`.
4. Replace placeholder `test`, `lint`, and `fmt` targets with the real project commands.
5. Start new work through an OpenSpec change before implementation.

## Template Notes

- `src/` and `tests/` are placeholders until the target project chooses a stack.
- `Makefile` is intentionally runtime-agnostic.
- `docs/openspec-bdd-tdd-template.md` is the default planning pattern for behavior-first delivery.

## Additional Guides

- `docs/openspec-bdd-tdd-template.md`: default OpenSpec + BDD/TDD planning template
- `docs/commit-strategy.md`: recommended commit message format for OpenSpec-based delivery
- `docs/git-branch-strategy.md`: recommended branch model aligned with OpenSpec changes
- `docs/how-to-split-spec-into-tasks.md`: practical guide for turning specs into executable tasks
- `docs/when-to-create-a-spec.md`: decision guide for when a change should become an OpenSpec spec
- `docs/template-checklist.md`: minimum checklist before reusing this template in another repository
