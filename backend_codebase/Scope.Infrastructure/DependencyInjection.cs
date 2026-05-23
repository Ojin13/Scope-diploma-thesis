using System.Diagnostics;
using System.Text;
using FirebaseAdmin;
using Google.Apis.Auth.OAuth2;
using Microsoft.AspNetCore.Authentication;
using Microsoft.AspNetCore.Authentication.JwtBearer;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;
using Scope.Application.Repositories;
using Scope.Application.Services;
using Scope.Infrastructure.Authentication;
using Scope.Infrastructure.Configuration;
using Scope.Infrastructure.Database;
using Scope.Infrastructure.Repositories;
using Scope.Infrastructure.Services;

namespace Scope.Infrastructure;

public static class DependencyInjection
{
    public static IServiceCollection AddInfrastructureServices(
        this IServiceCollection services,
        IConfiguration configuration
    )
    {
        // Register configuration settings
        services.Configure<DatabaseSettings>(
            configuration.GetSection(DatabaseSettings.SectionName)
        );
        services.Configure<FirebaseSettings>(
            configuration.GetSection(FirebaseSettings.SectionName)
        );
        services.Configure<GcsSettings>(configuration.GetSection(GcsSettings.SectionName));
        services.Configure<AppCheckSettings>(
            configuration.GetSection(AppCheckSettings.SectionName)
        );
        services.Configure<HmacSettings>(configuration.GetSection(HmacSettings.SectionName));
        services.Configure<JournalAiSettings>(
            configuration.GetSection(JournalAiSettings.SectionName)
        );
        services.Configure<AdminSettings>(configuration.GetSection(AdminSettings.SectionName));

        // Initialize Firebase Admin SDK
        var firebaseSettings =
            configuration.GetSection(FirebaseSettings.SectionName).Get<FirebaseSettings>()
            ?? throw new InvalidOperationException(
                $"Firebase configuration section '{FirebaseSettings.SectionName}' is missing"
            );

        // Integration tests set SkipInitialization=true and replace the auth
        // handler with a test scheme, so FirebaseApp + token verification are
        // never reached. Never set this flag in production.
        if (!firebaseSettings.SkipInitialization)
        {
            GoogleCredential firebaseCredential;

            if (firebaseSettings.HasJsonContent)
            {
                // Production: decode Base64 and parse JSON
                var json = Encoding.UTF8.GetString(
                    Convert.FromBase64String(firebaseSettings.ServiceAccountJson)
                );
                firebaseCredential = GoogleCredential.FromJson(json);
            }
            else
            {
                // Local development: use file path
                string serviceAccountPath = Path.IsPathRooted(firebaseSettings.ServiceAccountPath)
                    ? firebaseSettings.ServiceAccountPath
                    : Path.Combine(
                        AppDomain.CurrentDomain.BaseDirectory,
                        firebaseSettings.ServiceAccountPath
                    );

                if (!File.Exists(serviceAccountPath))
                {
                    throw new FileNotFoundException(
                        $"Firebase service account file not found at: {serviceAccountPath}"
                    );
                }

                firebaseCredential = GoogleCredential.FromFile(serviceAccountPath);
            }

            FirebaseApp.Create(new AppOptions { Credential = firebaseCredential });
        }

        // Register authentication
        services
            .AddAuthentication(JwtBearerDefaults.AuthenticationScheme)
            .AddScheme<AuthenticationSchemeOptions, FirebaseAuthenticationHandler>(
                JwtBearerDefaults.AuthenticationScheme,
                _ => { }
            );

        services.AddAuthorization();

        // Register HttpContextAccessor (required for CurrentUserService)
        services.AddHttpContextAccessor();

        // Register CurrentUserService
        services.AddScoped<ICurrentUserService, CurrentUserService>();

        // Register GCS Storage Service
        services.AddSingleton<IGcsStorageService, GcsStorageService>();

        // Register Journal Stat Analysis Service (Gemini Developer API)
        services.AddScoped<
            IJournalStatAnalysisService,
            GeminiDeveloperJournalStatAnalysisService
        >();

        // Register HttpClientFactory for AppCheckService
        services.AddHttpClient();

        // Register App Check Service (Singleton for JWK caching)
        services.AddSingleton<IAppCheckService, AppCheckService>();

        // Get database connection string from configuration
        var databaseSettings =
            configuration.GetSection(DatabaseSettings.SectionName).Get<DatabaseSettings>()
            ?? throw new InvalidOperationException(
                $"Database configuration section '{DatabaseSettings.SectionName}' is missing"
            );

        // Registers DatabaseContext with PostgreSQL connection string from configuration
        services.AddDbContext<DatabaseContext>(options =>
            options
                .UseNpgsql(
                    databaseSettings.ConnectionString,
                    b => b.MigrationsAssembly("Migrations.PostgreSql")
                )
                .LogTo(s => Debug.WriteLine(s))
                .UseLazyLoadingProxies()
        );

        // Registers AutoMapper for Infrastructure layer (Entity mappings)
        services.AddAutoMapper(typeof(DependencyInjection).Assembly);

        // Registers Unit of Work (manages all repositories and transactions)
        services.AddScoped<IUnitOfWork, UnitOfWork>();

        return services;
    }
}
