# Repository Guidelines

## Project Structure & Module Organization
This repository is a process template. Use `openspec/` for planning artifacts and keep implementation work in the standard top-level directories when this template is copied into a real project.

- `src/`: application source code.
- `tests/`: automated tests for `src/`.
- `docs/`: supporting design notes, usage docs, or decision records.
- `openspec/`: OpenSpec workspace for `specs/`, `changes/`, and related planning files.
- `.codex/skills/`: Installed Codex skills, including the OpenSpec workflow helpers.
- `AGENTS.md`: Contributor and agent instructions for this repository.

## Build, Test, and Development Commands
No runtime-specific build or test toolchain is defined yet. Use the `Makefile` as the primary command surface for local work.

- `make spec-list`: Show active changes.
- `make spec-show CHANGE=<change-id>`: Inspect a proposal, tasks, and spec deltas.
- `make spec-validate CHANGE=<change-id>`: Validate OpenSpec structure and formatting.
- `make spec-status CHANGE=<change-id>`: Check artifact progress for a change.
- `make spec-archive CHANGE=<change-id>`: Archive a completed change.
- `make verify`: Run the repository verification entry points.

When a runtime or package manager is introduced, add a single documented path for install, build, format, lint, and test.

## Coding Style & Naming Conventions
Use ASCII by default. Prefer clear, descriptive names and keep directory names kebab-case where they represent OpenSpec changes, for example `add-user-login`.

- Markdown: short sections, concrete language, actionable instructions.
- Paths: keep top-level structure shallow and predictable.
- New modules: use one naming style consistently across the codebase once a language stack is chosen.

## Testing Guidelines
There is no test framework configured yet. When adding code, include tests in the same change set and document the command used to run them. Prefer deterministic tests and name them after the behavior they verify, for example `auth_login_success`.

## Commit & Pull Request Guidelines
Git history is not available in this workspace, so no existing commit convention can be inferred. Use short, imperative commit messages such as `Add OpenSpec contributor guide`.

For pull requests:

- describe the change and why it is needed;
- link the relevant issue or OpenSpec change ID;
- include validation steps performed;
- attach screenshots only when UI behavior changes.

## Agent-Specific Instructions
Use OpenSpec before implementation work. Create or update a change in `openspec/changes/` first, validate it, then implement against the approved tasks in `src/` and `tests/`. When adapting this template to a real project, update `README.md`, `AGENTS.md`, and the `Makefile` together so the documented workflow stays accurate.
