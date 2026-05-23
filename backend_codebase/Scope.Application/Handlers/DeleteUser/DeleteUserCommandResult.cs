namespace Scope.Application.Handlers.DeleteUser;

public record DeleteUserCommandResult
{
    public required bool Success { get; init; }
}
