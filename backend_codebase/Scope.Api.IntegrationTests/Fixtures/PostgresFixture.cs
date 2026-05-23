using Testcontainers.PostgreSql;

namespace Scope.Api.IntegrationTests.Fixtures;

// Boots a single Postgres 17 container for the entire integration test
// assembly (xUnit collection fixture). Started once per test run, shared
// across every test class in PostgresCollection. Matches Supabase's
// major version so tests catch version-specific behavior.
public sealed class PostgresFixture : IAsyncLifetime
{
    public PostgreSqlContainer Container { get; } =
        new PostgreSqlBuilder()
            .WithImage("postgres:17")
            .WithDatabase("scope_integration")
            .WithUsername("test")
            .WithPassword("test")
            .Build();

    public string ConnectionString => Container.GetConnectionString();

    public Task InitializeAsync() => Container.StartAsync();

    public Task DisposeAsync() => Container.DisposeAsync().AsTask();
}
