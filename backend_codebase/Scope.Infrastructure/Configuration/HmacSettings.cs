namespace Scope.Infrastructure.Configuration;

public class HmacSettings
{
    public const string SectionName = "Hmac";

    public bool Enabled { get; set; } = true;

    // Max age of the request timestamp before we reject it. Guards against
    // replay attacks.
    public int TimestampToleranceSeconds { get; set; } = 60;

    // Authenticated routes that skip HMAC validation, used for endpoints
    // called before the client has an HMAC key.
    public List<string> BypassedRoutes { get; set; } =
        new List<string>
        {
            "/api/v1/health",
            "/api/v1/users/create",
            "/api/v1/users/hmac-key",
            "/api/v1/users/encrypted-encryption-key",
            "/api/v1/key-transfer",
        };
}
