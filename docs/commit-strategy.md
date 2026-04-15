# Commit Strategy

This template uses a Conventional Commits style adapted for OpenSpec-based delivery.

## Recommended Format

```text
<type>(<scope>): <subject> [<change-id>]
```

Examples:

```text
feat(auth): add login flow [add-user-login]
test(auth): add failing login scenarios [add-user-login]
style(ui): refine upload button colors [add-file-upload]
docs(template): add spec decision guide
chore(makefile): add openspec status target
```

## Why This Format

This format keeps commit history readable while preserving traceability back to the OpenSpec change being implemented.

- `type`: what kind of change this is
- `scope`: the area being changed
- `subject`: a short imperative summary
- `[change-id]`: optional but recommended for feature work tied to OpenSpec

## Recommended Types

- `feat`: new behavior or feature
- `fix`: bug fix
- `test`: new or updated tests
- `docs`: documentation only
- `refactor`: code restructuring without behavior change
- `style`: visual or formatting-only changes
- `chore`: tooling, maintenance, or repository housekeeping

## Scope Guidance

Use scopes that reflect how contributors understand the repository:

- feature areas: `auth`, `upload`, `billing`, `ui`
- workflow areas: `openspec`, `template`, `makefile`, `docs`

Keep scopes short and stable.

## Subject Guidance

Write the subject in imperative present tense:

- use `add login flow`, not `added login flow`
- use `refine upload styling`, not `refines upload styling`

Also:

- start with lowercase;
- do not end with a period;
- keep it short and specific.

## Commit Boundaries

Prefer one commit per meaningful step, not per tiny edit.

Good boundaries:

- define or update a spec
- add failing tests for a behavior
- implement a minimal slice of functionality
- complete a focused refinement or fix
- archive a completed OpenSpec change

Avoid noisy commits such as:

- `fix test`
- `update code`
- `adjust ui`

## Small Changes

For small UI or wording tweaks, include them in the relevant feature commit when they are part of the same change. Do not create a separate OpenSpec change or an isolated commit unless the adjustment has standalone value.
