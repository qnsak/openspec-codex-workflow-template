# OpenSpec + BDD/TDD Template

Use this template when creating an OpenSpec change that should follow a behavior-first, test-first workflow.

## 1. Proposal

Describe the change in plain language:

- What user or business problem is being solved?
- What is in scope?
- What is explicitly out of scope?
- What constraints matter?

Example:

```md
Add user login with email and password for existing account holders.
This change includes validation, authentication failure handling, and success flow.
This change does not include password reset or social login.
```

## 2. Spec Delta

Write requirements in OpenSpec format and define behavior with scenarios before writing tests.

```md
## ADDED Requirements
### Requirement: User Login
The system MUST allow a registered user to log in with email and password.

#### Scenario: Successful login
- WHEN the user submits valid credentials
- THEN the system authenticates the user
- AND returns a successful response

#### Scenario: Invalid password
- WHEN the user submits a valid email and invalid password
- THEN the system rejects the login attempt
```

## 3. BDD to Test Mapping

Convert each scenario into one or more executable tests.

- Successful login -> `tests/auth_login_success`
- Invalid password -> `tests/auth_login_invalid_password`
- Unknown account -> `tests/auth_login_unknown_user`

Keep test names behavior-oriented and deterministic.

## 4. Tasks Template

Use `tasks.md` to force the intended delivery order:

```md
## 1. Behavior Definition
- [ ] 1.1 Review and finalize requirement scenarios
- [ ] 1.2 Confirm edge cases and failure paths

## 2. Tests First
- [ ] 2.1 Add failing tests for successful login
- [ ] 2.2 Add failing tests for invalid password
- [ ] 2.3 Add failing tests for unknown account

## 3. Implementation
- [ ] 3.1 Implement minimal login flow
- [ ] 3.2 Add validation and error handling
- [ ] 3.3 Refine response structure if needed

## 4. Verification
- [ ] 4.1 Run the relevant test suite
- [ ] 4.2 Confirm all new tests pass
- [ ] 4.3 Check for regressions in related auth behavior
```

## 5. Apply Phase Rules

When implementing:

1. Do not start coding until scenarios are clear.
2. Write tests from scenarios first.
3. Confirm tests fail for the expected reason.
4. Implement the smallest change that makes tests pass.
5. Run tests again after each meaningful step.
6. Update task checkboxes immediately after completion.

## 6. Archive Check

Archive the change only after:

- requirements match delivered behavior;
- tests for all new scenarios exist and pass;
- tasks are fully checked off;
- the final behavior is reflected in `openspec/specs/`.
