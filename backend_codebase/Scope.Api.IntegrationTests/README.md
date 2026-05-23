# Scope.Api.IntegrationTests

Integration tests for the sync endpoint (`POST /api/v1/sync`). Boots the API in-process via `WebApplicationFactory<Program>` and runs it against a real PostgreSQL 17 instance managed by Testcontainers.

Scope is limited to the sync handler. Everything else (image upload, key transfer, bug reports, user CRUD) is covered by unit tests in `Scope.Application.Tests`.

## Running locally

```bash
# Requires Docker (Desktop, Colima, OrbStack, or Rancher) running.
dotnet test Scope.Api.IntegrationTests
```

First run pulls `postgres:17` (~140 MB, one-time). Subsequent runs are cached.

## Conventions

- Auth: `TestAuthenticationHandler` reads `X-Test-UserId`. No Firebase.
- DB reset: Respawn between every test.
- Time: `TestClock.BaseUtc` is a fixed timestamp, use `TestClock.AtSecond(n)` for ordering.
- GCS: `FakeGcsStorageService` replaces the real one.