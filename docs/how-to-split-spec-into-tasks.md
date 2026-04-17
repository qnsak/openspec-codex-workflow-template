# How to Split a Spec Into Tasks

Use this guide after a spec or OpenSpec change has been defined and before implementation starts.

## Goal

A spec explains what should be built. Tasks explain how to deliver it in small, verifiable steps.

Do not implement directly from a large spec without first breaking it into tasks.

## Flow Overview

```mermaid
flowchart TD
    A[Spec] --> B[Scenarios]
    B --> C[Tasks]
    C --> D[Failing Tests]
    D --> E[Implementation]
    E --> F[Verification]
```

## Recommended Task Layers

For this template, split work into these layers when possible:

1. behavior definition
2. tests first
3. implementation
4. verification

This keeps the workflow aligned with BDD/TDD.

## Example

Spec goal:

```text
Add user login with email and password.
```

Task breakdown:

```md
## 1. Behavior Definition
- [ ] 1.1 Confirm successful login scenario
- [ ] 1.2 Confirm invalid password scenario
- [ ] 1.3 Confirm unknown account scenario

## 2. Tests First
- [ ] 2.1 Add failing test for successful login
- [ ] 2.2 Add failing test for invalid password
- [ ] 2.3 Add failing test for unknown account

## 3. Implementation
- [ ] 3.1 Implement credential validation
- [ ] 3.2 Implement session creation
- [ ] 3.3 Implement auth failure response

## 4. Verification
- [ ] 4.1 Run auth-related tests
- [ ] 4.2 Confirm all new tests pass
- [ ] 4.3 Check for regressions in related flows
```

## Splitting Rules

Good tasks should be:

- small enough to complete and verify in one focused step;
- tied to a behavior, test, or implementation slice;
- ordered so later tasks depend on earlier ones naturally;
- easy to mark done without ambiguity.

Avoid tasks that are too broad, such as:

- `implement login`
- `handle upload`
- `fix UI`

Prefer tasks that describe one clear outcome.

## A Practical Way to Split

Start with the scenarios in the spec, then ask:

1. what behavior must be clarified first?
2. what tests should fail first?
3. what is the smallest implementation that can make those tests pass?
4. what needs to be verified after the code change?

The answers usually become the task list.

## When to Split Further

Split a task again if:

- it touches multiple modules at once;
- it mixes test creation and implementation in one step;
- it would produce a large commit;
- it is hard to review or validate by itself.

## Recommended Outcome

By the time implementation starts, `tasks.md` should make the next step obvious for either a developer or Codex.
