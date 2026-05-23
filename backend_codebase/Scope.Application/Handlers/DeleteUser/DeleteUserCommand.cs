using MediatR;

namespace Scope.Application.Handlers.DeleteUser;

public record DeleteUserCommand : IRequest<DeleteUserCommandResult>
{
    public required string UserId { get; init; }
}
