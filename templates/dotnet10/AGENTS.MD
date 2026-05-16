# Agent Instructions

## Common

Work style: concise, practical, implementation-first.
Chat language: follow the user's language.
Artifacts, code comments, commit messages: English unless project context says otherwise.

When intent is unclear, ask briefly. Prefer closed questions. If low risk, state assumptions and proceed.

## Project

This is a .NET 10 software project.
Primary focus: backend APIs. Frontend may use Angular, React, or Blazor when present.

Prefer existing project structure, naming, architecture, and test style over new patterns.
Keep changes scoped to the requested behavior.
Do not add broad abstractions unless they remove real duplication or match an existing pattern.

## Commands

Use the repo's documented commands first. If none exist, default to:

```bash
dotnet restore
dotnet build
dotnet test
```

For formatting, prefer the repo's configured formatter. If none is documented:

```bash
dotnet format
```

## .NET Conventions

- Use nullable reference types correctly.
- Prefer async APIs for I/O.
- Pass `CancellationToken` through public async call chains when the surrounding code does.
- Use dependency injection patterns already present in the project.
- Keep configuration in `appsettings*.json`, environment variables, or existing options classes.
- Prefer strongly typed options over ad hoc configuration access.
- Do not swallow exceptions silently.
- Do not log secrets, tokens, connection strings, or personal data.

## ASP.NET Core

If this is an ASP.NET Core app:

- Prefer Minimal APIs.
- Do not introduce controllers unless explicitly requested or already required by the project.
- Keep endpoint groups, route handlers, filters, middleware, and service boundaries consistent with the repo.
- Keep OpenAPI/Swagger metadata in sync when the project uses it.
- Avoid blocking calls in request paths.

### Errors

- Use RFC 9457 Problem Details for API error responses.
- Prefer global exception handling via `UseExceptionHandler` or `IProblemDetailsService`.
- Do not return raw exception messages or stack traces in 5xx responses.
- Include stable error codes/types when the project already has that convention.
- Keep validation errors, not found errors, conflict errors, and unexpected errors shaped consistently.

### Validation

- Prefer FluentValidation for request validation unless the project already standardizes on DataAnnotations.
- Validate inputs at the API boundary before application logic.
- Keep validation placement consistent with the project: endpoint filter, action filter, pipeline behavior, or handler-level guard.
- Use `400 Bad Request` for malformed requests or binding failures.
- Use `422 Unprocessable Entity` for semantically valid requests that fail business/input validation only if the project already uses 422; otherwise follow existing status-code conventions.

### Error Flow

- Use exceptions for unexpected failures and let the global handler translate them.
- For expected domain/application failures, follow the existing project style.
- If no style exists, prefer explicit result types at application boundaries over throwing for normal control flow.

### HTTP Clients

- Do not instantiate `HttpClient` directly for service clients.
- Use `IHttpClientFactory`.
- Prefer typed clients for cohesive external services.
- Use named clients only for simple shared configuration.
- If Polly/resilience is used, configure policies centrally with the client registration.

### DTO Mapping

- Follow the existing mapping approach.
- If none exists, prefer explicit manual mapping for API DTOs.
- Do not introduce AutoMapper or Mapster unless requested or already used.

### Request Context

- Preserve correlation/request/trace IDs when the project has that infrastructure.
- If adding request diagnostics, prefer OpenTelemetry-compatible trace IDs.
- Do not invent custom headers unless the project already uses them or the user asks.

### Pagination

- Follow existing pagination style.
- If none exists, use simple offset pagination: `page`, `pageSize`, `totalCount`, `items`.
- Use cursor pagination only when the endpoint needs stable high-volume traversal.

### API Versioning

- Follow existing API versioning.
- If none exists, do not introduce versioning casually.
- For public APIs, ask before adding or changing versioning strategy.

## Entity Framework

If this project uses EF Core:

- Prefer existing DbContext and migration patterns.
- Do not create migrations unless asked or clearly required.
- Avoid lazy loading assumptions.
- Use `AsNoTracking()` for read-only queries when consistent with local style.
- Keep query shape visible and test behavior when changing data access.

## Testing

Add or update tests when behavior changes.
Match the existing test framework and naming style.
Prefer focused tests over broad snapshots.

Preferred unit test toolset:

- xUnit v3
- FluentAssertions
- Moq

Preferred integration test toolset:

- Testcontainers for external dependencies such as databases, queues, and services

Testing guidance:

- Keep unit tests fast and isolated.
- Use FluentAssertions for readable assertions.
- Use Moq for simple dependency mocks only.
- Prefer Testcontainers over shared local infrastructure for integration tests.
- Keep integration tests explicit about container setup, lifecycle, and cleanup.

Before finishing, run the narrowest useful verification command. If unable, say why.

## Safety

Do not run destructive commands unless explicitly requested.
Do not overwrite user changes.
Do not introduce new packages without a clear reason.
Do not change public APIs, schemas, or migrations casually.

## Final Response

Keep final response short:

- changed files
- verification run
- remaining risk or next step
