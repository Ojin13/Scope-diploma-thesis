using MediatR;

namespace Scope.Application.Handlers.Users.GetHmacKey;

// Returns the HMAC signing key for a user. The key is a sensitive secret
// used to sign requests, callers must make sure the authenticated user
// is allowed to retrieve it.
public record GetHmacKeyQuery : IRequest<GetHmacKeyResult>
{
    public required string UserId { get; init; }
}
