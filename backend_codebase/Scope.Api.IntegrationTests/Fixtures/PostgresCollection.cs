namespace Scope.Api.IntegrationTests.Fixtures;

// xUnit collection definition: every test class that needs the shared
// Postgres container opts in with [Collection(PostgresCollection.Name)].
[CollectionDefinition(Name)]
public sealed class PostgresCollection : ICollectionFixture<PostgresFixture>
{
    public const string Name = "Postgres";
}
