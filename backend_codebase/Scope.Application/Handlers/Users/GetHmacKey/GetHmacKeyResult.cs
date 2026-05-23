namespace Scope.Application.Handlers.Users.GetHmacKey;

// Carries the HMAC signing key. Sensitive, do not log, cache in plaintext
// or expose in error messages.
public record GetHmacKeyResult
{
    public required string HmacKey { get; init; }
}
