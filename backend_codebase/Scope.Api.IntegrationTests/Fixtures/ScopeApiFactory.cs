using Microsoft.AspNetCore.Authentication;
using Microsoft.AspNetCore.Hosting;
using Microsoft.AspNetCore.Mvc.Testing;
using Microsoft.AspNetCore.TestHost;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.DependencyInjection.Extensions;
using Microsoft.Extensions.Logging;
using Scope.Application.Services;
using Scope.Infrastructure.Database;

namespace Scope.Api.IntegrationTests.Fixtures;

// Test host against the shared Postgres container. Overrides Firebase auth
// with TestAuthenticationHandler, applies EF migrations on construction,
// and configures the rest (HMAC off, AppCheck off, Firebase skipped) via
// env vars in the ctor.
public sealed class ScopeApiFactory : WebApplicationFactory<Program>
{
    public CapturedLogs Logs { get; } = new();
    public FakeGcsStorageService Gcs { get; } = new();

    public ScopeApiFactory(string connectionString)
    {
        Environment.SetEnvironmentVariable("ASPNETCORE_ENVIRONMENT", "Testing");
        Environment.SetEnvironmentVariable("Database__ConnectionString", connectionString);
        Environment.SetEnvironmentVariable("Firebase__SkipInitialization", "true");
        Environment.SetEnvironmentVariable("Firebase__ServiceAccountPath", "unused");
        Environment.SetEnvironmentVariable("Hmac__Enabled", "false");
        Environment.SetEnvironmentVariable("AppCheck__Enabled", "false");
        Environment.SetEnvironmentVariable("JournalAi__Enabled", "false");
        Environment.SetEnvironmentVariable("JournalAi__ApiKey", "unused");
        Environment.SetEnvironmentVariable("JournalAi__Model", "unused");
        Environment.SetEnvironmentVariable("Admin__Password", "unused");
        Environment.SetEnvironmentVariable("Gcs__BucketName", "test-bucket");
        Environment.SetEnvironmentVariable("Gcs__SignedUrlExpirationMinutes", "15");
        Environment.SetEnvironmentVariable("Gcs__MaxFileSizeBytes", "5242880");
    }

    protected override void ConfigureWebHost(IWebHostBuilder builder)
    {
        builder.UseEnvironment("Testing");

        builder.ConfigureLogging(logging =>
        {
            logging.AddProvider(new CapturingLoggerProvider(Logs));
        });

        builder.ConfigureTestServices(services =>
        {
            services
                .AddAuthentication(TestAuthenticationHandler.SchemeName)
                .AddScheme<AuthenticationSchemeOptions, TestAuthenticationHandler>(
                    TestAuthenticationHandler.SchemeName,
                    _ => { }
                );

            services.RemoveAll<IGcsStorageService>();
            services.AddSingleton<IGcsStorageService>(Gcs);
        });
    }

    public async Task EnsureDatabaseMigratedAsync()
    {
        using var scope = Services.CreateScope();
        var db = scope.ServiceProvider.GetRequiredService<DatabaseContext>();
        await db.Database.MigrateAsync();
    }
}
