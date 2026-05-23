using System.Security.Cryptography;
using System.Text;
using Microsoft.Extensions.Options;
using Scope.Application.Repositories;
using Scope.Application.Services;
using Scope.Domain;
using Scope.Domain.Exceptions;
using Scope.Infrastructure.Configuration;

namespace Scope.Api.Middleware;

// Validates the HMAC signature on every authenticated request.
// Unauthenticated requests and bypassed routes skip it. Must run after
// UseAuthorization so the user identity is available.
public class HmacValidationMiddleware
{
    // Body read cap. 10 MB is plenty; sync payloads are the largest we see.
    private const long MaxBodySizeBytes = 10 * 1024 * 1024;

    private readonly RequestDelegate _next;
    private readonly ILogger<HmacValidationMiddleware> _logger;
    private readonly HmacSettings _settings;

    public HmacValidationMiddleware(
        RequestDelegate next,
        ILogger<HmacValidationMiddleware> logger,
        IOptions<HmacSettings> settings
    )
    {
        _next = next;
        _logger = logger;
        _settings = settings.Value;
    }

    public async Task InvokeAsync(
        HttpContext context,
        ICurrentUserService currentUserService,
        IUnitOfWork unitOfWork
    )
    {
        // Skip if HMAC validation is disabled.
        if (!_settings.Enabled)
        {
            await _next(context);
            return;
        }

        // Skip bypassed routes.
        var path = context.Request.Path.Value ?? string.Empty;
        if (IsRouteBypassed(path))
        {
            _logger.LogDebug("HMAC validation bypassed for route: {Path}", path);
            await _next(context);
            return;
        }

        // Anonymous endpoints handle their own auth, nothing to verify here.
        if (context.User.Identity?.IsAuthenticated != true)
        {
            await _next(context);
            return;
        }

        // Require X-Timestamp header.
        if (
            !context.Request.Headers.TryGetValue("X-Timestamp", out var timestampValues)
            || string.IsNullOrWhiteSpace(timestampValues.ToString())
        )
        {
            _logger.LogWarning("HMAC timestamp header missing for {Path}", path);
            throw new HmacException(
                "HMAC timestamp header is required",
                401,
                ErrorCodes.HmacMissing
            );
        }

        // Require X-HMAC header.
        if (
            !context.Request.Headers.TryGetValue("X-HMAC", out var hmacValues)
            || string.IsNullOrWhiteSpace(hmacValues.ToString())
        )
        {
            _logger.LogWarning("HMAC signature header missing for {Path}", path);
            throw new HmacException(
                "HMAC signature header is required",
                401,
                ErrorCodes.HmacMissing
            );
        }

        // Parse and validate timestamp.
        var timestampString = timestampValues.ToString();
        if (!long.TryParse(timestampString, out var timestampSeconds))
        {
            _logger.LogWarning(
                "HMAC timestamp is not a valid number: {Timestamp}",
                timestampString
            );
            throw new HmacException(
                "HMAC timestamp is not valid",
                401,
                ErrorCodes.HmacTimestampInvalid
            );
        }

        var nowSeconds = DateTimeOffset.UtcNow.ToUnixTimeSeconds();
        var drift = Math.Abs(nowSeconds - timestampSeconds);
        if (drift > _settings.TimestampToleranceSeconds)
        {
            _logger.LogWarning(
                "HMAC timestamp expired. Drift: {Drift}s, tolerance: {Tolerance}s",
                drift,
                _settings.TimestampToleranceSeconds
            );
            throw new HmacException(
                "HMAC timestamp has expired",
                401,
                ErrorCodes.HmacTimestampExpired
            );
        }

        if (context.Request.ContentLength > MaxBodySizeBytes)
        {
            _logger.LogWarning(
                "HMAC validation rejected oversized body: {ContentLength} bytes for {Path}",
                context.Request.ContentLength,
                path
            );
            throw new HmacException(
                "Request body too large for HMAC validation",
                413,
                ErrorCodes.HmacBodyTooLarge
            );
        }

        context.Request.EnableBuffering();

        // Strict byte limit so a lying Content-Length or chunked stream
        // can't blow up memory.
        string body;
        {
            using var memoryStream = new MemoryStream();
            var buffer = new byte[8192];
            long totalBytesRead = 0;
            int bytesRead;
            while ((bytesRead = await context.Request.Body.ReadAsync(buffer)) > 0)
            {
                totalBytesRead += bytesRead;
                if (totalBytesRead > MaxBodySizeBytes)
                {
                    _logger.LogWarning(
                        "HMAC validation rejected oversized body: {ContentLength} bytes for {Path}",
                        context.Request.ContentLength,
                        path
                    );
                    throw new HmacException(
                        "Request body too large for HMAC validation",
                        413,
                        ErrorCodes.HmacBodyTooLarge
                    );
                }

                memoryStream.Write(buffer, 0, bytesRead);
            }

            body = Encoding.UTF8.GetString(memoryStream.GetBuffer(), 0, (int)memoryStream.Length);
            context.Request.Body.Position = 0;
        }

        // Get user's HMAC key from database.
        var userId = currentUserService.UserId;
        if (string.IsNullOrEmpty(userId))
        {
            _logger.LogWarning("HMAC validation: authenticated but no userId claim");
            throw new HmacException(
                "User identity not available",
                401,
                ErrorCodes.HmacUserNotFound
            );
        }

        var user = await unitOfWork.Users.GetByIdAsync(userId);
        if (user == null)
        {
            _logger.LogWarning("HMAC validation: user {UserId} no longer exists (deleted)", userId);
            throw new DomainException("Account has been deleted", 409, ErrorCodes.AccountDeleted);
        }
        if (string.IsNullOrEmpty(user.HmacKey))
        {
            _logger.LogWarning("HMAC key not found for user {UserId}", userId);
            throw new HmacException("No HMAC key found for user", 401, ErrorCodes.HmacKeyNotFound);
        }

        // Rebuild the signing payload. Must match the client interceptor:
        // METHOD\nPATH\nTIMESTAMP\nBODY.
        var method = context.Request.Method.ToUpperInvariant();
        var signingPath = context.Request.Path.Value ?? string.Empty;
        if (context.Request.QueryString.HasValue)
        {
            signingPath += context.Request.QueryString.Value;
        }

        var payload = $"{method}\n{signingPath}\n{timestampString}\n{body}";

        _logger.LogDebug(
            "HMAC validation for {Method} {Path} - Timestamp: {Timestamp}",
            method,
            signingPath,
            timestampString
        );

        var keyBytes = Convert.FromBase64String(user.HmacKey);
        var payloadBytes = Encoding.UTF8.GetBytes(payload);
        var computedHash = HMACSHA256.HashData(keyBytes, payloadBytes);
        var computedHex = Convert.ToHexString(computedHash).ToLowerInvariant();

        // Constant time comparison to avoid timing leaks.
        var receivedHex = hmacValues.ToString();
        var computedBytes = Encoding.UTF8.GetBytes(computedHex);
        var receivedBytes = Encoding.UTF8.GetBytes(receivedHex);

        if (!CryptographicOperations.FixedTimeEquals(computedBytes, receivedBytes))
        {
            _logger.LogWarning(
                "HMAC verification FAILED for user {UserId} on {Method} {Path} - Expected: {Expected}, Received: {Received}",
                userId,
                method,
                path,
                computedHex,
                receivedHex
            );
            throw new HmacException("HMAC signature is invalid", 401, ErrorCodes.HmacInvalid);
        }

        _logger.LogInformation(
            "HMAC verification OK for user {UserId} on {Method} {Path}",
            userId,
            method,
            path
        );
        await _next(context);
    }

    private bool IsRouteBypassed(string path)
    {
        return _settings.BypassedRoutes.Any(route =>
            path.StartsWith(route, StringComparison.OrdinalIgnoreCase)
        );
    }
}
