# Template Repository Checklist

Use this checklist before copying this template into a new project or sharing it with a team.

## Required Files

- `README.md` explains that this repository is a workflow template.
- `AGENTS.md` documents contributor and agent rules.
- `Makefile` provides the standard command entry points.
- `TEMPLATE_SETUP.md` explains how to adapt the template.
- `docs/openspec-bdd-tdd-template.md` defines the default planning pattern.
- `openspec/` exists and is ready for change management.

## Required Decisions Before Real Project Use

- Choose the project runtime and package manager.
- Define the canonical test command.
- Define the canonical lint and format commands.
- Confirm where source code and tests will live.
- Decide whether extra project-specific rules belong in `openspec/project.md`.

## Verification Checklist

- `make help` lists the expected targets.
- `make spec-list` runs successfully.
- `README.md` and `AGENTS.md` match the target project's actual structure.
- Placeholder commands in `Makefile` have been replaced if the project already has a toolchain.
- The team knows to start work from an OpenSpec change, not directly from code edits.
