using Scope.Application.DataContracts.Interfaces;
using Scope.Domain.Entities.Checklist;

namespace Scope.Application.DataContracts;

public record ChecklistItemData : IBaseSyncData
{
    public required string Id { get; init; }
    public string? UserId { get; init; }
    public required ChecklistItemType ItemType { get; init; }
    public required bool IsCompleted { get; init; }
    public DateTime? CompletedAtUtc { get; init; }
    public required DateTime CreatedAt { get; init; }
    public required DateTime UpdatedAt { get; init; }
    public required bool IsDeleted { get; init; }
}
