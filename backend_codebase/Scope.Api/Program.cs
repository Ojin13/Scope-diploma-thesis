using System.Text.Json;
using System.Text.Json.Serialization;
using Asp.Versioning;
using Scope.Api.Middleware;
using Scope.Application;
using Scope.Infrastructure;

var builder = WebApplication.CreateBuilder(args);

// Dependency Injection
builder.Services.AddApplicationServices();
builder.Services.AddInfrastructureServices(builder.Configuration);
builder.Services.AddAutoMapper(typeof(Program).Assembly);

builder
    .Services.AddControllers()
    // Configure JSON serialization to use camelCase (dart convention)
    // and handle enums as strings instead of integers
    .AddJsonOptions(options =>
    {
        options.JsonSerializerOptions.Converters.Add(
            new JsonStringEnumConverter(JsonNamingPolicy.CamelCase)
        );
        options.JsonSerializerOptions.PropertyNamingPolicy = JsonNamingPolicy.CamelCase;
    });

// API Versioning: uses URL segment strategy (e.g., /api/v1/habits)
builder
    .Services.AddApiVersioning(options =>
    {
        // Requests without a version default to v1.0
        options.DefaultApiVersion = new ApiVersion(1, 0);
        options.AssumeDefaultVersionWhenUnspecified = true;
        // Adds "api-supported-versions" header to responses so clients can discover available versions
        options.ReportApiVersions = true;
        // Read version from URL path segment only
        options.ApiVersionReader = new UrlSegmentApiVersionReader();
    })
    // Integrates versioning with Swagger/OpenAPI document generation
    .AddApiExplorer(options =>
    {
        // Format version as "v1", "v2", etc. in Swagger group names
        options.GroupNameFormat = "'v'VVV";
        // Replace {version} placeholder in routes with actual version number in Swagger UI
        options.SubstituteApiVersionInUrl = true;
    });

builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen(options =>
{
    options.SwaggerDoc(
        "v1",
        new Microsoft.OpenApi.Models.OpenApiInfo { Title = "Scope API", Version = "v1" }
    );
});

var app = builder.Build();

// Global exception handler
app.UseMiddleware<GlobalExceptionHandler>();

if (app.Environment.IsDevelopment())
{
    app.UseSwagger();
    app.UseSwaggerUI(options =>
    {
        options.SwaggerEndpoint("/swagger/v1/swagger.json", "Scope API v1");
    });
}

app.UseHttpsRedirection();

app.UseMiddleware<AppCheckMiddleware>();

app.UseAuthentication();
app.UseAuthorization();

app.UseMiddleware<HmacValidationMiddleware>();

app.MapControllers();

app.Run();

// Exposes the implicit Program class from top-level statements so
// WebApplicationFactory<Program> in the integration test project can
// construct a test host. No runtime behavior change.
public partial class Program { }
