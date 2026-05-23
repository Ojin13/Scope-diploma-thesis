namespace Scope.Application.Handlers.ResetUser;

public record ResetUserCommandResult
{
    public required bool Success { get; init; }

    // UTC timestamp of the reset from User.ResetAt, returned so the
    // initiating device can mirror it into its local lastResetAtUtc.
    // Null when Success is false.
    public DateTime? ResetAtUtc { get; init; }
}
