namespace Scope.Application.Handlers.CreateUser;

public record CreateUserCommandResult
{
    public required string UserId { get; init; }
}
