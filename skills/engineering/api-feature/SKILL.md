---
name: api-feature
description: Use when the user wants to design or implement a backend API endpoint or API feature in a .NET Minimal API project, including route contract, validation, Problem Details, tests, and OpenAPI updates.
---

# API Feature

Purpose: build a small, consistent API feature from requirement to tested endpoint.

## Defaults

- Target .NET Minimal APIs.
- Do not introduce controllers.
- Define the API contract before implementation.
- Keep the feature as a small vertical slice.
- Think through validation, error shape, status codes, tests, and OpenAPI.
- Ask 1-3 closed questions only when the contract is unclear.

## Workflow

1. Clarify the API contract:
   - method
   - route
   - request DTO
   - response DTO
   - status codes
   - auth/authz
2. Define validation and error behavior.
3. Identify service/handler changes.
4. Implement the smallest endpoint slice.
5. Add or update tests.
6. Update OpenAPI metadata when the project uses it.
7. Run the narrowest useful verification.

## Contract Rules

- Prefer explicit request and response DTOs.
- Keep route names and endpoint groups consistent with the project.
- Use `CancellationToken` when calling async services.
- Preserve existing auth/authz patterns.
- Do not change public contracts casually.

## Validation And Errors

- Prefer FluentValidation unless the project has a different standard.
- Validate at the API boundary.
- Use RFC 9457 Problem Details for API errors.
- Do not leak raw exception messages in 5xx responses.
- Use existing project conventions for `400`, `401`, `403`, `404`, `409`, and `422`.
- If no convention exists, ask before choosing between `400` and `422` for validation failures.

## Tests

- Add or update unit tests for application/service behavior when useful.
- Add or update integration tests for endpoint behavior when the endpoint contract changes.
- Prefer xUnit v3, FluentAssertions, Moq, and Testcontainers when the project uses or allows them.
- Cover success path and at least one important failure path.
- Do not weaken existing tests to fit the implementation.

## OpenAPI

When OpenAPI/Swagger is used:

- Keep summaries, request/response types, status codes, and error responses in sync.
- Document Problem Details responses when the project has that pattern.
- Keep endpoint names/tags consistent.

## Final Shape

```text
Endpoint:

Contract:

Validation/errors:

Tests:

Verification:

Risk:
```

Keep it short.
