using Microsoft.Extensions.DependencyInjection;
using Scope.Infrastructure.Database;

namespace Scope.Api.IntegrationTests.Fixtures;

// Shared lifecycle for every integration test. Boots ScopeApiFactory
// against the class's Postgres fixture, applies migrations once, and
// wipes the database before every test so each test sees a clean slate
// without paying the migration cost per-test.
[Collection(PostgresCollection.Name)]
public abstract class IntegrationTestBase : IAsyncLifetime
{
    protected PostgresFixture Postgres { get; }
    protected ScopeApiFactory Factory { get; private set; } = null!;
    protected DatabaseResetHelper DbReset { get; private set; } = null!;

    protected string TestUserId { get; } = Guid.NewGuid().ToString();

    protected IntegrationTestBase(PostgresFixture postgres)
    {
        Postgres = postgres;
    }

    public virtual async Task InitializeAsync()
    {
        Factory = new ScopeApiFactory(Postgres.ConnectionString);
        await Factory.EnsureDatabaseMigratedAsync();

        DbReset = new DatabaseResetHelper(Postgres.ConnectionString);
        await DbReset.ResetAsync();
    }

    public virtual Task DisposeAsync()
    {
        Factory.Dispose();
        return Task.CompletedTask;
    }

    protected HttpClient CreateAuthenticatedClient(string? userIdOverride = null)
    {
        var client = Factory.CreateClient();
        client.DefaultRequestHeaders.Add(
            TestAuthenticationHandler.UserIdHeader,
            userIdOverride ?? TestUserId
        );
        return client;
    }

    protected IServiceScope CreateScope() => Factory.Services.CreateScope();

    protected async Task<T> QueryDbAsync<T>(Func<DatabaseContext, Task<T>> query)
    {
        using var scope = CreateScope();
        var db = scope.ServiceProvider.GetRequiredService<DatabaseContext>();
        return await query(db);
    }
}
