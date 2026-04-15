# When to Create a Spec

Use this guide to decide whether a change should go through OpenSpec or can be handled as a direct edit.

## Decision Flow

```mermaid
flowchart TD
    A[Proposed change] --> B{Changes user-visible behavior?}
    B -- Yes --> E{Needs explicit acceptance criteria?}
    B -- No --> C{Should remain traceable as a product decision?}
    C -- Yes --> F[Create an OpenSpec change]
    C -- No --> D[Direct edit or include in an existing change]
    E -- Yes --> F
    E -- No --> G{Part of a larger active feature?}
    G -- Yes --> H[Add it to the current change tasks]
    G -- No --> D
```

## Create an OpenSpec Change

Create a spec-backed change when the work introduces or changes:

- a user-facing feature, such as login or file upload;
- business rules, permissions, validations, or workflow steps;
- acceptance criteria that need explicit review;
- behavior that affects multiple layers, such as UI, API, and storage;
- knowledge the team should be able to trace later.

Examples:

- add user login
- add file upload
- restrict downloads to authenticated users
- enforce file size and type validation

## Usually Do Not Create a Separate Spec

Handle the change directly, or as part of an existing change, when the work is limited to:

- label or field name updates;
- copywriting fixes;
- color, spacing, typography, or layout adjustments;
- refactors that do not change behavior;
- small bug fixes with obvious expected behavior.

Examples:

- change `Email` to `Email Address`
- adjust button color
- fix padding on the upload form

## Add It to an Existing Change Instead

If the work is a small part of a larger feature already in progress, add it to that change's `tasks.md` instead of opening a new spec.

Examples:

- rename a field while building the login page;
- refine success-state colors during file upload work;
- update validation text as part of an auth feature.

## Quick Decision Rule

Create a spec if at least two of these are true:

1. the change affects user-visible behavior;
2. the change needs explicit acceptance criteria;
3. the change should remain traceable as a product decision.
