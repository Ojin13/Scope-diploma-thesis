using Npgsql;
using Respawn;

namespace Scope.Api.IntegrationTests.Fixtures;

// Resets the Postgres container's data between tests without dropping
// the schema. Respawn discovers all tables and issues one FK-safe DELETE
// pass; faster than truncate-cascade and doesn't need migrations re-run.
// Built once per test-class fixture (reflection cost) and reused.
public sealed class DatabaseResetHelper
{
    private readonly string _connectionString;
    private Respawner? _respawner;

    public DatabaseResetHelper(string connectionString)
    {
        _connectionString = connectionString;
    }

    public async Task ResetAsync()
    {
        await using var connection = new NpgsqlConnection(_connectionString);
        await connection.OpenAsync();

        _respawner ??= await Respawner.CreateAsync(
            connection,
            new RespawnerOptions
            {
                DbAdapter = DbAdapter.Postgres,
                SchemasToInclude = new[] { "public" },
                TablesToIgnore = new[] { new Respawn.Graph.Table("__EFMigrationsHistory") },
            }
        );

        await _respawner.ResetAsync(connection);
    }
}
