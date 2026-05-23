using Scope.Application.DataContracts.Interfaces;

namespace Scope.Application.DataContracts;

public record ProjectData : IBaseSyncData
{
    public required string Id { get; init; }

    // Nullable on the wire to match the other user-owned contracts.
    // The sync controller overrides this from the auth context before
    // the handler runs, client values are never trusted.
    public string? UserId { get; init; }
    public required string Name { get; init; }
    public required string Description { get; init; }
    public required DateTime CreatedAt { get; init; }
    public required DateTime UpdatedAt { get; init; }
    public required bool IsDeleted { get; init; }
}
