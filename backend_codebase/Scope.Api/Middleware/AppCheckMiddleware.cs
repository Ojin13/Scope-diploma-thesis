using Microsoft.Extensions.Options;
using Scope.Application.Services;
using Scope.Domain;
using Scope.Domain.Exceptions;
using Scope.Infrastructure.Configuration;

namespace Scope.Api.Middleware;

public class AppCheckMiddleware
{
    private readonly RequestDelegate _next;
    private readonly ILogger<AppCheckMiddleware> _logger;
    private readonly AppCheckSettings _settings;

    public AppCheckMiddleware(
        RequestDelegate next,
        ILogger<AppCheckMiddleware> logger,
        IOptions<AppCheckSettings> settings
    )
    {
        _next = next;
        _logger = logger;
        _settings = settings.Value;
    }

    public async Task InvokeAsync(HttpContext context, IAppCheckService appCheckService)
    {
        // Skip validation if App Check is disabled.
        if (!_settings.Enabled)
        {
            await _next(context);
            return;
        }

        // Check if the current route is bypassed.
        var path = context.Request.Path.Value ?? string.Empty;
        if (IsRouteBypassed(path))
        {
            _logger.LogDebug("App Check bypassed for route: {Path}", path);
            await _next(context);
            return;
        }

        // Extract App Check token from header.
        if (!context.Request.Headers.TryGetValue(_settings.HeaderName, out var tokenValues))
        {
            _logger.LogWarning("App Check token missing in request to {Path}", path);
            throw new AppCheckException(
                "App Check token is required",
                403,
                ErrorCodes.AppCheckTokenMissing
            );
        }

        string token = tokenValues.ToString();

        if (string.IsNullOrWhiteSpace(token))
        {
            _logger.LogWarning("App Check token is empty in request to {Path}", path);
            throw new AppCheckException(
                "App Check token is required",
                403,
                ErrorCodes.AppCheckTokenEmpty
            );
        }

        // Validate the App Check token.
        bool isValid = await appCheckService.ValidateTokenAsync(token);

        if (!isValid)
        {
            _logger.LogWarning("Invalid App Check token for request to {Path}", path);
            throw new AppCheckException(
                "Invalid App Check token",
                403,
                ErrorCodes.AppCheckTokenInvalid
            );
        }

        _logger.LogDebug("App Check token validated successfully for {Path}", path);

        // Token is valid, continue to next middleware.
        await _next(context);
    }

    private bool IsRouteBypassed(string path)
    {
        return _settings.BypassedRoutes.Any(route =>
            path.StartsWith(route, StringComparison.OrdinalIgnoreCase)
        );
    }
}
