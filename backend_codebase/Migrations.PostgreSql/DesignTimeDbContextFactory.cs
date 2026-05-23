using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Design;
using Scope.Infrastructure.Database;

namespace Migrations.PostgreSql;

// Used by EF Core at design time, for example when running migrations or
// building the migration bundle. Without this factory EF would boot the
// normal app startup, which needs Firebase configuration that CI does
// not have at build time. The factory skips all of that and creates the
// DbContext with just a connection string.
public class DesignTimeDbContextFactory : IDesignTimeDbContextFactory<DatabaseContext>
{
    public DatabaseContext CreateDbContext(string[] args)
    {
        var optionsBuilder = new DbContextOptionsBuilder<DatabaseContext>();

        var connectionString = GetConnectionString(args);

        optionsBuilder
            .UseNpgsql(connectionString, b => b.MigrationsAssembly("Migrations.PostgreSql"))
            .UseLazyLoadingProxies();

        return new DatabaseContext(optionsBuilder.Options);
    }

    private static string GetConnectionString(string[] args)
    {
        // efbundle passes the connection string via --connection in CI.
        for (int i = 0; i < args.Length - 1; i++)
        {
            if (args[i] == "--connection")
            {
                return args[i + 1];
            }
        }

        // Local default so dotnet ef commands work without extra args.
        return "Host=localhost;Port=5433;Database=scope_db;Username=scope_admin;Password=<db-password>";
    }
}
