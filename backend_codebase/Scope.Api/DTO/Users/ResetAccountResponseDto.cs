namespace Scope.Api.DTO.Users;

public record ResetAccountResponseDto
{
    public required bool Success { get; init; }

    // UTC reset timestamp returned so the initiating device can mirror it
    // locally. Without that mirror the next sync from this device would
    // fail the reset barrier. Null when Success is false.
    public DateTime? ResetAtUtc { get; init; }
}
