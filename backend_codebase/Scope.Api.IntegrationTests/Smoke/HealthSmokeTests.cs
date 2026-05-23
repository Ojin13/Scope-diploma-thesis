using System.Net;
using Scope.Api.IntegrationTests.Fixtures;

namespace Scope.Api.IntegrationTests.Smoke;

// Smoke check that the test host boots against Postgres, migrations apply,
// and an anonymous endpoint responds. If this fails, no other integration
// test can pass - triage the fixture before looking at individual tests.
[Collection(PostgresCollection.Name)]
public sealed class HealthSmokeTests : IAsyncLifetime
{
    private readonly PostgresFixture _postgres;
    private ScopeApiFactory _factory = null!;

    public HealthSmokeTests(PostgresFixture postgres)
    {
        _postgres = postgres;
    }

    public async Task InitializeAsync()
    {
        _factory = new ScopeApiFactory(_postgres.ConnectionString);
        await _factory.EnsureDatabaseMigratedAsync();
    }

    public Task DisposeAsync()
    {
        _factory.Dispose();
        return Task.CompletedTask;
    }

    [Fact]
    public async Task Health_endpoint_returns_200()
    {
        using var client = _factory.CreateClient();

        var response = await client.GetAsync("/api/v1/health");

        response.StatusCode.Should().Be(HttpStatusCode.OK);
    }
}
