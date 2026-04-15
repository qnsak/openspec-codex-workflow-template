# Git Branch Strategy

This template recommends a lightweight branch strategy aligned with OpenSpec changes, not full traditional Git Flow.

## Recommended Model

Use:

- `main`: the stable branch
- `feature/<change-id>`: one branch per OpenSpec change
- `hotfix/<name>`: urgent production or stability fixes

Examples:

```text
feature/add-user-login
feature/add-file-upload
hotfix/fix-login-timeout
```

## Workflow Mapping

```mermaid
flowchart TD
    A[OpenSpec change<br/>add-user-login] --> B[Create branch<br/>feature/add-user-login]
    B --> C[Commit work<br/>feat(auth): add login flow [add-user-login]]
    C --> D[Open pull request]
    D --> E[Merge to main]
    E --> F[Archive OpenSpec change]
```

## Why Not Full Git Flow

Traditional Git Flow adds branches such as `develop`, `release/*`, and `hotfix/*`. That model can work for large teams with formal release trains, but it is often too heavy when OpenSpec is already managing change planning and review.

In this template:

- OpenSpec manages change definition and task flow
- feature branches isolate implementation work
- commit messages preserve readable history

This reduces duplicated process.

## Branch to Change Mapping

Keep the branch name aligned with the OpenSpec change ID whenever possible.

Example:

- OpenSpec change: `add-user-login`
- Git branch: `feature/add-user-login`
- Commit: `feat(auth): add login flow [add-user-login]`

This makes it easy to connect specs, branches, pull requests, and commit history.

## When to Use a Feature Branch

Use a feature branch when:

- the work introduces a new feature;
- the work changes behavior or workflow;
- the work spans multiple commits or review steps.

## When a Direct Commit May Be Fine

For very small documentation or template maintenance changes, a direct commit may be acceptable if the repository workflow allows it. If the change affects behavior, planning, or a tracked feature, use a feature branch.

## When to Add More Branch Types

Only introduce `develop` or `release/*` if the team truly needs:

- long-running integration work;
- staged release hardening;
- versioned release coordination across contributors.

Do not add those branches by default.
