using MediatR;

namespace Scope.Application.Handlers.Users.GetCurrentUser;

// Full user row for the authenticated caller. The handler reads the id
// from ICurrentUserService, there's no way to query another user through
// this, which is why returning the full record is safe.
public record GetCurrentUserQuery : IRequest<GetCurrentUserResult>;
