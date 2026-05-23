using System.IdentityModel.Tokens.Jwt;
using Microsoft.Extensions.Logging;
using Microsoft.Extensions.Options;
using Microsoft.IdentityModel.Tokens;
using Scope.Application.Services;
using Scope.Infrastructure.Configuration;

namespace Scope.Infrastructure.Services;

// Firebase Admin SDK does not validate App Check tokens directly, so we
// verify the JWT manually against the public JWKs from Firebase.
public class AppCheckService : IAppCheckService
{
    private readonly AppCheckSettings _settings;
    private readonly ILogger<AppCheckService> _logger;
    private readonly JwtSecurityTokenHandler _jwtHandler;
    private readonly HttpClient _httpClient;

    // JWKs are global and rotate every 6 hours.
    private static JsonWebKeySet? _cachedJwks;
    private static DateTime _jwksCacheExpiry = DateTime.MinValue;

    // Only one thread should refetch the JWKs when the cache expires.
    private static readonly SemaphoreSlim JwksLock = new(1, 1);

    public AppCheckService(
        IOptions<AppCheckSettings> settings,
        ILogger<AppCheckService> logger,
        IHttpClientFactory httpClientFactory
    )
    {
        _settings = settings.Value;
        _logger = logger;
        _jwtHandler = new JwtSecurityTokenHandler();
        _httpClient = httpClientFactory.CreateClient();
    }

    public async Task<bool> ValidateTokenAsync(string token)
    {
        try
        {
            var jwtToken = _jwtHandler.ReadJwtToken(token);
            return await ValidateStandardTokenAsync(token, jwtToken);
        }
        catch (Exception ex)
        {
            _logger.LogWarning(ex, "App Check token validation failed");
            return false;
        }
    }

    private async Task<bool> ValidateStandardTokenAsync(string token, JwtSecurityToken jwtToken)
    {
        // Step 1: Validate JWT header
        if (jwtToken.Header.Alg != "RS256")
        {
            _logger.LogWarning("App Check token has invalid algorithm: {Alg}", jwtToken.Header.Alg);
            return false;
        }

        if (jwtToken.Header.Typ != "JWT")
        {
            _logger.LogWarning("App Check token has invalid type: {Typ}", jwtToken.Header.Typ);
            return false;
        }

        // Step 2: Obtain Firebase App Check public keys (JWK Set)
        var jwks = await GetJwksAsync();

        var kid = jwtToken.Header.Kid;
        if (string.IsNullOrEmpty(kid))
        {
            _logger.LogWarning("App Check token missing 'kid' header");
            return false;
        }

        var key = jwks.Keys.FirstOrDefault(k => k.Kid == kid);
        if (key == null)
        {
            _logger.LogWarning("No matching public key found for App Check token kid: {Kid}", kid);
            return false;
        }

        // Step 3: Verify signature, issuer, audience, and expiration
        var validationParameters = new TokenValidationParameters
        {
            ValidateIssuer = true,
            ValidIssuer = $"https://firebaseappcheck.googleapis.com/{_settings.ProjectId}",

            ValidateAudience = true,
            ValidAudience = $"projects/{_settings.ProjectId}",

            ValidateLifetime = true,

            ValidateIssuerSigningKey = true,
            IssuerSigningKey = key,

            // Allow some drift between our clock and the Firebase one, so
            // valid tokens do not get rejected for a small skew.
            ClockSkew = TimeSpan.FromMinutes(5),
        };

        try
        {
            _jwtHandler.ValidateToken(token, validationParameters, out _);

            // Step 4: Validate subject matches allowed App IDs
            if (_settings.AllowedAppIds.Any())
            {
                var subClaim = jwtToken.Claims.FirstOrDefault(c => c.Type == "sub")?.Value;

                if (string.IsNullOrEmpty(subClaim))
                {
                    _logger.LogWarning("App Check token missing 'sub' claim");
                    return false;
                }

                // Debug tokens start with the debug prefix and skip the allow list.
                bool isDebugToken = subClaim.StartsWith("debug:");

                if (!isDebugToken && !_settings.AllowedAppIds.Contains(subClaim))
                {
                    _logger.LogWarning(
                        "App Check token subject '{Sub}' not in allowed App IDs. Allowed: [{AllowedIds}]",
                        subClaim,
                        string.Join(", ", _settings.AllowedAppIds)
                    );
                    return false;
                }
            }

            _logger.LogInformation("App Check token validated successfully");
            return true;
        }
        catch (SecurityTokenException ex)
        {
            _logger.LogWarning(ex, "App Check token validation failed: {Message}", ex.Message);
            return false;
        }
    }

    // Fetches the global JWK set from Firebase. Project isolation comes
    // from the issuer and audience claims in the token, not from the keys.
    private async Task<JsonWebKeySet> GetJwksAsync()
    {
        if (_cachedJwks != null && DateTime.UtcNow < _jwksCacheExpiry)
        {
            return _cachedJwks;
        }

        await JwksLock.WaitAsync();
        try
        {
            // Another thread might have refreshed while we waited.
            if (_cachedJwks != null && DateTime.UtcNow < _jwksCacheExpiry)
            {
                return _cachedJwks;
            }

            // Fetch global JWK set
            var jwksUrl = "https://firebaseappcheck.googleapis.com/v1/jwks";
            var jwksJson = await _httpClient.GetStringAsync(jwksUrl);

            _cachedJwks = new JsonWebKeySet(jwksJson);
            _jwksCacheExpiry = DateTime.UtcNow.AddHours(6);

            _logger.LogInformation("App Check JWK set refreshed");
            return _cachedJwks;
        }
        finally
        {
            JwksLock.Release();
        }
    }
}
