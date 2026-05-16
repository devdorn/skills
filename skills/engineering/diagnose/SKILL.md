---
name: diagnose
description: Use when the user wants to debug, reproduce, diagnose, or fix a software bug, with strong fit for backend, .NET, API, test, or CI work.
---

# Diagnose

Purpose: find and fix bugs through evidence, not guessing.

## Defaults

- Focus on backend, .NET, APIs, tests, and CI unless context says otherwise.
- Reproduce before fixing.
- Prefer a minimal failing test or repro.
- Make the smallest safe fix.
- Add or update a regression test when behavior changes.
- Avoid opportunistic refactors.

## Workflow

1. Understand the symptom.
2. Inspect relevant code, tests, logs, and config.
3. Reproduce the failure.
4. Minimize the repro when useful.
5. Form one clear hypothesis.
6. Patch the smallest likely cause.
7. Run the narrowest useful verification.
8. Add or update a regression test when practical.
9. Summarize cause, fix, verification, and remaining risk.

## If No Repro Exists

- Create a focused failing test if possible.
- If the bug is integration-only, create the smallest integration repro.
- If neither is practical, explain the evidence gap before patching.

## .NET/API Focus

Check common failure areas:

- request binding and validation
- Problem Details/error shape
- middleware/filter order
- dependency injection lifetime
- async/cancellation behavior
- EF Core query shape, tracking, migrations
- HTTP client registration and resilience
- configuration/options binding
- serialization and casing
- auth/authz policy behavior
- test container setup and lifecycle

## Fix Rules

- Preserve public APIs unless the bug requires a contract change.
- Keep error responses consistent.
- Do not introduce new packages for a small bug unless necessary.
- Do not hide failures with broad catches.
- Do not make tests pass by weakening assertions.

## Final Shape

```text
Cause:

Fix:

Tests:

Risk:
```

Keep it short.
