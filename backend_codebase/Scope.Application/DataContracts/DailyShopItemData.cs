using Scope.Application.DataContracts.Interfaces;
using Scope.Domain.Entities.Inventory;

namespace Scope.Application.DataContracts;

public record DailyShopItemData : IBaseSyncData
{
    public required string Id { get; init; }
    public string? UserId { get; init; }
    public required string Name { get; init; }
    public required string Description { get; init; }
    public required string ImagePath { get; init; }
    public ItemType ItemType { get; init; }
    public required string BaseStats { get; init; }
    public required string BonusStats { get; init; }
    public required int BuyPrice { get; init; }
    public required int ItemLevel { get; init; }
    public ItemRarity Rarity { get; init; }
    public required string TemplateId { get; init; }
    public required DateTime CreatedAt { get; init; }
    public required DateTime UpdatedAt { get; init; }
    public required bool IsDeleted { get; init; }
}
