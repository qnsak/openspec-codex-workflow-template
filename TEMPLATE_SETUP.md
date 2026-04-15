# Template Setup Guide

Use this guide when copying this repository into a new project.

## 1. Copy the Template

Bring these files and directories into the target repository:

- `AGENTS.md`
- `README.md`
- `Makefile`
- `docs/openspec-bdd-tdd-template.md`
- `openspec/`
- optional placeholders: `src/`, `tests/`, `docs/`

## 2. Initialize or Refresh OpenSpec

If the target repository does not already use OpenSpec, run:

```bash
openspec init --tools codex
```

If OpenSpec is already installed and you upgraded the CLI, run:

```bash
openspec update
```

## 3. Adapt the Repository Metadata

Update these files to match the real project:

- `README.md`: replace template wording with project-specific overview and commands
- `AGENTS.md`: document the actual source layout, stack, and contribution rules
- `Makefile`: replace placeholder `test`, `lint`, and `fmt` targets with real commands

## 4. Set the Delivery Convention

Keep the default planning flow unless the team agrees otherwise:

1. define the change in OpenSpec;
2. write or refine behavior scenarios;
3. create tests first;
4. implement minimal code;
5. run verification;
6. archive the completed change.

## 5. Start the First Change

Example prompt for Codex:

```text
Use openspec-propose to create a change for <feature-name> and follow docs/openspec-bdd-tdd-template.md
```

Then validate from the terminal:

```bash
make spec-list
make spec-show CHANGE=<change-id>
make spec-validate CHANGE=<change-id>
```

## 6. Before Team Adoption

Confirm the target repository has:

- one agreed test command;
- one agreed lint or format path;
- a documented source and test layout;
- a clear rule for when changes must be archived.
