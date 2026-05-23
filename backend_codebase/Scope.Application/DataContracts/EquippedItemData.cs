using Scope.Application.DataContracts.Interfaces;
using Scope.Domain.Entities.Inventory;

namespace Scope.Application.DataContracts;

public record EquippedItemData : IBaseSyncData
{
    public required string Id { get; init; }
    public string? UserId { get; init; }
    public required EquipmentSlot Slot { get; init; }
    public required string ItemInstanceId { get; init; }
    public required DateTime CreatedAt { get; init; }
    public required DateTime UpdatedAt { get; init; }
    public required bool IsDeleted { get; init; }
}
