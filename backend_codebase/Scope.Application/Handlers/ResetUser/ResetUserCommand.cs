using MediatR;

namespace Scope.Application.Handlers.ResetUser;

public record ResetUserCommand : IRequest<ResetUserCommandResult>
{
    public required string UserId { get; init; }
}
